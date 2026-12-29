#!/usr/bin/env python3
"""Zero-dependency validator for bdu-fstec-fingerprints."""

from __future__ import annotations

import json
import pathlib
import re
import sys
from typing import Any

ROOT = pathlib.Path(__file__).resolve().parent.parent
CPE_RE = re.compile(
    r"^cpe:2\.3:([aoh]):([a-z0-9._-]+):([a-z0-9._-]+):\*:\*:\*:\*:\*:\*:\*:\*$"
)
TOKEN_RE = re.compile(r"^[a-z0-9][a-z0-9._-]*$")
REG_NUM_RE = re.compile(r"^[0-9]+$")
PRIVATE_IP_RE = re.compile(r"\b(?:10\.\d{1,3}\.\d{1,3}\.\d{1,3}|192\.168\.\d{1,3}\.\d{1,3}|172\.(?:1[6-9]|2\d|3[01])\.\d{1,3}\.\d{1,3})\b")


def load_json(path: pathlib.Path) -> Any:
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except Exception as exc:
        raise ValueError(f"{path.relative_to(ROOT)}: invalid JSON: {exc}") from exc


def validate_mapping(errors: list[str]) -> set[str]:
    path = ROOT / "data" / "bdu-product-mapping.json"
    data = load_json(path)
    if not isinstance(data, list) or not data:
        errors.append("bdu-product-mapping.json must be a non-empty JSON array")
        return set()

    seen_cpes: set[str] = set()
    seen_reg: dict[str, str] = {}
    exact_entries: dict[str, list[tuple[str, bool]]] = {}

    allowed = {
        "part",
        "vendor",
        "product",
        "registryNumbers",
        "exactNames",
        "productPatterns",
        "vendorPatterns",
    }

    for idx, entry in enumerate(data):
        ctx = f"bdu-product-mapping.json[{idx}]"
        if not isinstance(entry, dict):
            errors.append(f"{ctx}: must be an object")
            continue

        extra = set(entry.keys()) - allowed
        missing = {"part", "vendor", "product"} - set(entry.keys())
        if extra:
            errors.append(f"{ctx}: unexpected fields: {sorted(extra)}")
        if missing:
            errors.append(f"{ctx}: missing fields: {sorted(missing)}")
            continue

        part, vendor, product = entry["part"], entry["vendor"], entry["product"]
        if part not in ("a", "o", "h"):
            errors.append(f"{ctx}: invalid part {part!r}")
        if not isinstance(vendor, str) or not TOKEN_RE.match(vendor):
            errors.append(f"{ctx}: invalid vendor {vendor!r}")
        if not isinstance(product, str) or not TOKEN_RE.match(product):
            errors.append(f"{ctx}: invalid product {product!r}")

        cpe = f"cpe:2.3:{part}:{vendor}:{product}:*:*:*:*:*:*:*:*"
        if cpe in seen_cpes:
            errors.append(f"{ctx}: duplicate CPE {cpe}")
        seen_cpes.add(cpe)

        reg_nums = entry.get("registryNumbers") or []
        exact_names = entry.get("exactNames") or []
        prod_patterns = entry.get("productPatterns") or []
        vendor_patterns = entry.get("vendorPatterns") or []

        if not (reg_nums or exact_names or prod_patterns):
            errors.append(f"{ctx}: must specify at least one of registryNumbers, exactNames, productPatterns")

        if not isinstance(reg_nums, list):
            errors.append(f"{ctx}: registryNumbers must be a list")
        else:
            for reg in reg_nums:
                if not isinstance(reg, str) or not REG_NUM_RE.match(reg):
                    errors.append(f"{ctx}: invalid registryNumber {reg!r}")
                elif reg in seen_reg:
                    errors.append(
                        f"{ctx}: duplicate registryNumber {reg!r} (already mapped to {seen_reg[reg]})"
                    )
                else:
                    seen_reg[reg] = cpe

        for field_name, values in (
            ("exactNames", exact_names),
            ("productPatterns", prod_patterns),
            ("vendorPatterns", vendor_patterns),
        ):
            if not isinstance(values, list):
                errors.append(f"{ctx}: {field_name} must be a list")
                continue
            seen_vals: set[str] = set()
            for val in values:
                if not isinstance(val, str) or len(val) < 2:
                    errors.append(f"{ctx}: invalid {field_name} item {val!r}")
                elif val != val.lower():
                    errors.append(f"{ctx}: {field_name} item {val!r} must be lowercase")
                elif val in seen_vals:
                    errors.append(f"{ctx}: duplicate {field_name} item {val!r}")
                seen_vals.add(val)

        has_vp = bool(vendor_patterns)
        for en in exact_names:
            exact_entries.setdefault(en, []).append((cpe, has_vp))

    for en, entries in exact_entries.items():
        if len(entries) > 1:
            without_vp = [cpe for cpe, has_vp in entries if not has_vp]
            if len(without_vp) > 1:
                errors.append(
                    f"bdu-product-mapping.json: ambiguous shared exactName {en!r} without vendorPatterns: {without_vp}"
                )

    return seen_cpes


def validate_fingerprints(known_cpes: set[str], errors: list[str]) -> dict[str, Any]:
    path = ROOT / "data" / "http-fingerprints.json"
    data = load_json(path)
    if not isinstance(data, dict) or set(data.keys()) != {"header", "body"}:
        errors.append("http-fingerprints.json must have exact keys 'header' and 'body'")
        return {}

    for section in ("header", "body"):
        rules = data[section]
        if not isinstance(rules, dict):
            errors.append(f"http-fingerprints.json.{section} must be an object")
            continue
        for name, rule in rules.items():
            ctx = f"http-fingerprints.json.{section}[{name!r}]"
            if not isinstance(rule, dict):
                errors.append(f"{ctx}: must be an object")
                continue
            cpe = rule.get("cpe")
            if not isinstance(cpe, str) or not CPE_RE.match(cpe):
                errors.append(f"{ctx}: invalid cpe {cpe!r}")
            elif cpe not in known_cpes:
                errors.append(
                    f"{ctx}: cpe {cpe} is missing from data/bdu-product-mapping.json"
                )

            if rule.get("regexEngine") not in ("js", "pcre", "re2"):
                errors.append(f"{ctx}: invalid regexEngine {rule.get('regexEngine')!r}")

            raw_regex = rule.get("regex")
            regex_list = [raw_regex] if isinstance(raw_regex, str) else raw_regex
            if not isinstance(regex_list, list) or not regex_list:
                errors.append(f"{ctx}: regex must be a non-empty string or array")
                continue
            for rx in regex_list:
                if not isinstance(rx, str) or not rx:
                    errors.append(f"{ctx}: empty regex")
                    continue
                if "[^>]*" in rx or "[^>]" + "+" in rx:
                    errors.append(f"{ctx}: unbounded [^>]* / [^>]+ is forbidden (use [^<>]{{0,500}})")
                try:
                    compiled = re.compile(rx, re.IGNORECASE | re.MULTILINE)
                except re.error as exc:
                    errors.append(f"{ctx}: invalid regex {rx!r}: {exc}")
                    continue
                if compiled.groups < 1:
                    errors.append(
                        f"{ctx}: regex {rx!r} must have at least 1 capture group for version"
                    )

    return data


def validate_conditional_probes(known_cpes: set[str], errors: list[str]) -> int:
    path = ROOT / "data" / "conditional-probes.json"
    if not path.exists():
        return 0
    data = load_json(path)
    if not isinstance(data, list) or not data:
        errors.append("conditional-probes.json must be a non-empty JSON array")
        return 0

    seen_ids: set[str] = set()
    for idx, probe in enumerate(data):
        ctx = f"conditional-probes.json[{idx}]"
        pid = probe.get("id")
        if not isinstance(pid, str) or not TOKEN_RE.match(pid):
            errors.append(f"{ctx}: invalid id {pid!r}")
        elif pid in seen_ids:
            errors.append(f"{ctx}: duplicate id {pid!r}")
        else:
            seen_ids.add(pid)

        if probe.get("method") != "GET":
            errors.append(f"{ctx}: only read-only GET probes are allowed")
        probe_path = probe.get("probePath", "")
        if not isinstance(probe_path, str) or not probe_path.startswith("/") or probe_path.startswith("//"):
            errors.append(f"{ctx}: invalid probePath {probe_path!r}")

        cpes: list[str] = []
        if "cpe" in probe:
            cpes.append(probe["cpe"])
        if "models" in probe and isinstance(probe["models"], dict):
            cpes.extend(probe["models"].values())
        if not cpes:
            errors.append(f"{ctx}: must define cpe or models")
        for cpe in cpes:
            if not isinstance(cpe, str) or not CPE_RE.match(cpe):
                errors.append(f"{ctx}: invalid cpe {cpe!r}")
            elif cpe not in known_cpes:
                errors.append(f"{ctx}: cpe {cpe} is missing from data/bdu-product-mapping.json")

        trigger = probe.get("rootTrigger") or {}
        for k in ("headerRegex", "cookieRegex", "bodyRegex", "pathOrLocationRegex", "skipIfPassiveRegex"):
            if k in trigger:
                try:
                    re.compile(trigger[k], re.IGNORECASE | re.MULTILINE)
                except re.error as exc:
                    errors.append(f"{ctx}.rootTrigger.{k}: invalid regex: {exc}")

        extract = probe.get("extract") or {}
        for k in ("modelRegex", "versionPattern"):
            if k in extract:
                try:
                    compiled = re.compile(extract[k], re.IGNORECASE | re.MULTILINE)
                    if compiled.groups < 1:
                        errors.append(f"{ctx}.extract.{k}: needs at least 1 capture group")
                except re.error as exc:
                    errors.append(f"{ctx}.extract.{k}: invalid regex: {exc}")

    return len(data)


def validate_estimators(known_cpes: set[str], errors: list[str]) -> int:
    est_dir = ROOT / "data" / "version-estimators"
    if not est_dir.exists():
        return 0
    count = 0
    for path in sorted(est_dir.glob("*.json")):
        count += 1
        data = load_json(path)
        ctx = str(path.relative_to(ROOT))
        cpe = data.get("cpe")
        if not isinstance(cpe, str) or not CPE_RE.match(cpe):
            errors.append(f"{ctx}: invalid cpe {cpe!r}")
        elif cpe not in known_cpes:
            errors.append(f"{ctx}: cpe {cpe} is missing from bdu-product-mapping.json")
        for idx, stamp in enumerate(data.get("assetDateStamps", [])):
            rx = stamp.get("regex", "")
            try:
                compiled = re.compile(rx)
                if compiled.groups < 1:
                    errors.append(f"{ctx}.assetDateStamps[{idx}]: regex needs 1 capture group")
            except re.error as exc:
                errors.append(f"{ctx}.assetDateStamps[{idx}]: invalid regex: {exc}")
    return count


def validate_whatweb_plugins(errors: list[str]) -> int:
    plugin_dir = ROOT / "whatweb-plugins"
    if not plugin_dir.exists():
        return 0
    plugins = sorted(plugin_dir.glob("*.rb"))
    for path in plugins:
        txt = path.read_text(encoding="utf-8")
        rel = str(path.relative_to(ROOT))
        if PRIVATE_IP_RE.search(txt):
            errors.append(f"{rel}: contains private RFC1918 IP address (use RFC5737 TEST-NET like 192.0.2.1)")
        if path.name != "websoft.rb" and ("[^>]" + "*" in txt or "[^>]" + "+" in txt):
            errors.append(f"{rel}: contains unbounded [^>]* / [^>]+ (use [^<>]{{0,500}})")
    return len(plugins)


def run_fixture_tests(fingerprints: dict[str, Any], errors: list[str]) -> int:
    fixtures = [
        # Headers (v0.1 + v0.2)
        ("header", "Websoft HCM (header)", "x-websoft-version: 2023.2.500", "2023.2.500"),
        ("header", "Websoft HCM (header)", "server: WebSoft HCM/2024.2.100", "2024.2.100"),
        ("header", "1C-Bitrix Site Manager (header)", "b-powered-by: Bitrix SM/22.0.100", "22.0.100"),
        ("header", "TrueConf Server (header)", "server: TrueConf Server/5.2.9", "5.2.9"),
        ("header", "UserGate NGFW (header)", "server: UserGate NGFW/7.1.0", "7.1.0"),
        ("header", "CommuniGate Pro (header)", "server: CommuniGatePro/6.3.18", "6.3.18"),
        ("header", "Angie (header)", "server: Angie PRO/1.12.4", "1.12.4"),
        ("header", "AVReg avregd (header)", "server: avregd/6.3-html5", "6.3-html5"),
        ("header", "Metabase (header)", "x-metabase-version: v0.50.24", "0.50.24"),
        ("header", "Rejetto HTTP File Server (header)", "server: HFS 2.3m", "2.3m"),
        ("header", "Sonatype Nexus Repository Manager (header)", "server: Nexus/3.68.1-02 (OSS)", "3.68.1-02"),
        ("header", "IBM WebSphere Application Server (header)", "server: WebSphere Application Server/9.0.5.14", "9.0.5.14"),
        ("header", "aiohttp (header)", "server: Python/3.12 aiohttp/3.10.5", "3.10.5"),
        # Body (v0.1 + v0.2)
        ("body", "Websoft HCM", '<script src="/scripts/wt-common.js?v=2023.2.500"></script>', "2023.2.500"),
        ("body", "1C-Bitrix Site Manager", '<meta name="generator" content="Bitrix Site Manager 22.0.100" />', "22.0.100"),
        ("body", "TrueConf Server", "<div>TrueConf Server v.5.2.9</div>", "5.2.9"),
        ("body", "UserGate NGFW", "<footer>UserGate NGFW 7.1.0</footer>", "7.1.0"),
        ("body", "Netcat CMS", '<meta name="generator" content="NetCat 6.1" />', "6.1"),
        ("body", "Rukovoditel CRM", '<link href="template/css/default.css?v=3.7.2" /><a href="/index.php?module=users/login">Login</a>', "3.7.2"),
        ("body", "Webasyst", '<script src="/wa-content/js/jquery-wa/wa.core.js?v=4.0.3.1114"></script>', "4.0.3.1114"),
        ("body", "Shop-Script", '<script src="/wa-apps/shop/js/frontend.js?v=12.5.0"></script>', "12.5.0"),
        ("body", "DIAFAN.CMS", '<meta name="generator" content="DIAFAN.CMS 7.6.5" />', "7.6.5"),
        ("body", "Termidesk", "fetch('/api/auth/v6.1/authenticators');", "6.1"),
        ("body", "Olimpoks", "<footer>Номер версии: 5.4.9.15502 <br> &copy; ООО «ТЕРМИКА», www.termika.ru</footer>", "5.4.9.15502"),
        ("body", "Keysystems Web-Torgi KS", "<title>::: КС-Торги. Версия 18.2.6.7136 :::</title>", "18.2.6.7136"),
        ("body", "Keysystems Svod-SMART", "<div>СВОД-СМАРТ, ВЕРСИЯ 24.2.848.1125</div>", "24.2.848.1125"),
        ("body", "BPMSoft", 'BPMSoft.coreVersion = "1.5.0.3120";', "1.5.0.3120"),
        ("body", "Megaplan", 'window.megaplanStaticHostUri = "https://cdn.megaplan.ru/r2510.27309.402";', "2510.27309.402"),
        ("body", "INDIGO Testing System", "<!-- Система тестирования INDIGO v5.2.1, &copy; Indigo Software Technologies, https://indigotech.ru/ -->", "5.2.1"),
        ("body", "BARS.Web-Svody", "RIA.ScriptLoaderMask = '/static/application/{0}?v=3.1.2.11';", "3.1.2.11"),
        ("body", "Gitea", '<a href="https://about.gitea.com">Powered by Gitea</a> <span>Version: 1.22.3</span>', "1.22.3"),
        ("body", "Elementor Website Builder", '<meta name="generator" content="Elementor 3.21.4" />', "3.21.4"),
        # Negative fixtures (anti-FP)
        ("body", "Websoft HCM", "<html><body>Welcome to HR portal</body></html>", None),
        ("header", "Websoft HCM (header)", "server: nginx/1.26.0", None),
        ("body", "Rukovoditel CRM", '<link href="css/default.css?v=3.7.2" /><a href="/about/rukovoditel">О руководителе</a>', None),
        ("body", "Termidesk", "fetch('/api/auth/v1.0/login');", None),
        ("body", "Megaplan", '<link href="https://evil.example?a=.megaplan.ru/r2510.1.2/favicon.ico" />', None),
        ("body", "BARS.Web-Svody", "RIA.ScriptLoaderMask = '/static/application/{0}?v=1.0.101.63450';", None),
        ("body", "Elementor Website Builder", '<meta name="generator" content="Elementor Pro 3.21.0" />', None),
        ("body", "Gitea", "<p>Gitea Version: 1.22.3</p>", None),
    ]

    for section, rule_name, sample, expected in fixtures:
        rule = fingerprints.get(section, {}).get(rule_name)
        if not rule:
            errors.append(f"fixture: missing rule {section}.{rule_name}")
            continue
        raw = rule["regex"]
        patterns = [raw] if isinstance(raw, str) else raw
        matched: str | None = None
        for rx in patterns:
            m = re.search(rx, sample, re.IGNORECASE | re.MULTILINE)
            if m:
                matched = m.group(1)
                break
        if matched != expected:
            errors.append(
                f"fixture failed for {section}.{rule_name}: expected {expected!r}, got {matched!r}"
            )
    return len(fixtures)


def main() -> int:
    errors: list[str] = []

    for schema_path in sorted((ROOT / "schemas").glob("*.json")):
        load_json(schema_path)

    known_cpes = validate_mapping(errors)
    fingerprints = validate_fingerprints(known_cpes, errors)
    probe_count = validate_conditional_probes(known_cpes, errors)
    est_count = validate_estimators(known_cpes, errors)
    plugin_count = validate_whatweb_plugins(errors)
    fixture_count = run_fixture_tests(fingerprints, errors) if fingerprints else 0

    if errors:
        for err in errors:
            print(f"ERROR: {err}", file=sys.stderr)
        return 1

    print(
        f"OK: {len(known_cpes)} BDU product mappings, "
        f"{len(fingerprints['header'])} header rules, "
        f"{len(fingerprints['body'])} body rules, "
        f"{probe_count} conditional GET probes, "
        f"{est_count} version estimator(s), "
        f"{plugin_count} WhatWeb plugins, "
        f"{fixture_count} fixture tests passed."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

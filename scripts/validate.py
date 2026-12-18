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

    for idx, entry in enumerate(data):
        ctx = f"bdu-product-mapping.json[{idx}]"
        if not isinstance(entry, dict):
            errors.append(f"{ctx}: must be an object")
            continue

        allowed = {"part", "vendor", "product", "registryNumbers", "productPatterns"}
        extra = set(entry.keys()) - allowed
        missing = allowed - set(entry.keys())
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

        reg_nums = entry["registryNumbers"]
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

        patterns = entry["productPatterns"]
        if not isinstance(patterns, list) or not patterns:
            errors.append(f"{ctx}: productPatterns must be a non-empty list")
        else:
            seen_pat: set[str] = set()
            for pat in patterns:
                if not isinstance(pat, str) or len(pat) < 2:
                    errors.append(f"{ctx}: invalid productPattern {pat!r}")
                elif pat != pat.lower():
                    errors.append(f"{ctx}: productPattern {pat!r} must be lowercase")
                elif pat in seen_pat:
                    errors.append(f"{ctx}: duplicate productPattern {pat!r}")
                seen_pat.add(pat)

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


def run_fixture_tests(fingerprints: dict[str, Any], errors: list[str]) -> int:
    fixtures = [
        ("header", "Websoft HCM (header)", "x-websoft-version: 2023.2.500", "2023.2.500"),
        ("header", "Websoft HCM (header)", "server: WebSoft HCM/2024.2.100", "2024.2.100"),
        ("header", "1C-Bitrix Site Manager (header)", "b-powered-by: Bitrix SM/22.0.100", "22.0.100"),
        ("header", "TrueConf Server (header)", "server: TrueConf Server/5.2.9", "5.2.9"),
        ("header", "UserGate NGFW (header)", "server: UserGate NGFW/7.1.0", "7.1.0"),
        ("header", "CommuniGate Pro (header)", "server: CommuniGatePro/6.3.18", "6.3.18"),
        ("body", "Websoft HCM", '<script src="/scripts/wt-common.js?v=2023.2.500"></script>', "2023.2.500"),
        ("body", "Websoft HCM", "<title>Портал — WebSoft HCM 2023.2.500</title>", "2023.2.500"),
        ("body", "1C-Bitrix Site Manager", '<meta name="generator" content="Bitrix Site Manager 22.0.100" />', "22.0.100"),
        ("body", "TrueConf Server", "<div>TrueConf Server v.5.2.9</div>", "5.2.9"),
        ("body", "UserGate NGFW", "<footer>UserGate NGFW 7.1.0</footer>", "7.1.0"),
        ("body", "Netcat CMS", '<meta name="generator" content="NetCat 6.1" />', "6.1"),
        # Negative fixtures
        ("body", "Websoft HCM", "<html><body>Welcome to HR portal</body></html>", None),
        ("header", "Websoft HCM (header)", "server: nginx/1.26.0", None),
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
    est_count = validate_estimators(known_cpes, errors)
    fixture_count = run_fixture_tests(fingerprints, errors) if fingerprints else 0

    if errors:
        for err in errors:
            print(f"ERROR: {err}", file=sys.stderr)
        return 1

    print(
        f"OK: {len(known_cpes)} BDU product mappings, "
        f"{len(fingerprints['header'])} header rules, "
        f"{len(fingerprints['body'])} body rules, "
        f"{est_count} version estimator(s), "
        f"{fixture_count} fixture tests passed."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

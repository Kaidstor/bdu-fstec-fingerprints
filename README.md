# bdu-fstec-fingerprints

Открытый каталог расширений для сопоставления и пассивного обнаружения российского и локального ПО из **БДУ ФСТЭК России** (`vulxml.zip`).

*Open, machine-readable catalog of BDU FSTEC Russia → CPE 2.3 product mappings, passive HTTP version fingerprints, safe conditional GET version probes, static version estimators and WhatWeb plugins.*

## Зачем нужен этот репозиторий

Международные базы детекта веб-технологий (**Wappalyzer / WebAppAnalyzer**, **WhatWeb**, **Vulners**, **nuclei-templates**) ориентированы на мировой стек и почти не покрывают российское корпоративное и ведомственное ПО. При попытке сопоставить выгрузку **БДУ ФСТЭК России** (`https://bdu.fstec.ru/files/documents/vulxml.zip`) с результатами сканеров возникают три системные проблемы:

1. **Кириллические `<bducpe>` с юрлицами и коллизии имён.** Вместо канонического ASCII CPE (`cpe:2.3:a:websoft:websoft_hcm:...`) в выгрузке встречаются записи вида `bducpe:1.0:a:ооо_\«вебсофт_девелопмент\»:websoft_hcm:*`, а короткие названия без проверки производителя (`Exchange Server`, `vCenter Server`, `USG`, `R7000`) конфликтуют между собой.
2. **Нет пассивных HTTP-сигнатур и плагинов WhatWeb.** Для большинства продуктов из БДУ без CVE (Р7-Офис, МойОфис/Squadus, Svace, Мегаплан, СВОД-СМАРТ, ОЛИМПОКС, Web-торги КС, Термидеск, БАРС, INDIGO, IntraService, CRM Руководитель, BPMSoft, WebSoft HCM, TrueConf, UserGate и др.) нет готовых открытых правил обнаружения.
3. **Скрытые версии за reverse-proxy или в JSON-эндпоинтах.** Часть систем не отдаёт номер версии в заголовках или HTML корня, но позволяет безопасно оценить ветку по статике или получить версию одним read-only `GET`-запросом после подтверждения маркера на `/`.

Цель репозитория — вести общую, проверяемую и свободную от ложных срабатываний базу таких сигнатур для всего сообщества ИБ.

## Покрытие (v0.2)

| Компонент | Файл | Покрытие |
|---|---|---|
| **Маппинг БДУ ФСТЭК ↔ CPE 2.3** | [`data/bdu-product-mapping.json`](data/bdu-product-mapping.json) | **234 продукта** (номера Реестра Минцифры `registryNumbers`, строгие `exactNames` + `vendorPatterns`, проверено на всех `987 504` записях `<soft>` в `vulxml.zip` — 0 коллизий) |
| **Пассивные HTTP-правила версий** | [`data/http-fingerprints.json`](data/http-fingerprints.json) | **51 правило** (`13` по заголовкам + `38` по телу ответа) для **42 продуктов** |
| **Условные read-only GET-пробы версий** | [`data/conditional-probes.json`](data/conditional-probes.json) | **16 проб** (14 веб-продуктов + 2 мультимодельные пробы `Zyxel ZLD` и `NETGEAR` на 34 модели = **48 продуктов**) |
| **Оценщики версий по статике** | [`data/version-estimators/*.json`](data/version-estimators) | **2 каталога** (`WebSoft HCM`, `ELMA365`) |
| **Плагины WhatWeb** | [`whatweb-plugins/*.rb`](whatweb-plugins) | **134 пассивных плагина** (без активных запросов на `-a 1`, с same-origin guard и защитой от ReDoS) |
| **Схемы и валидатор** | [`schemas/`](schemas), [`scripts/validate.py`](scripts/validate.py) | JSON Schema Draft 2020-12 + валидатор без внешних зависимостей (схемы, связность CPE, анти-ReDoS, 40 фикстур, `ruby -c`) |

### Ключевые группы покрытых продуктов

- **Российские офисные, корпоративные и госплатформы:** Р7-Офис (сервер `reg=5318`), ONLYOFFICE Document Server, МойОфис / Squadus, WebSoft HCM (WebTutor), 1С-Битрикс + Битрикс24 + модули (Аспро, `abcwww.customform`, `sprint.editor`, `jcode.photocompare`), 1С:Предприятие 8, ELMA365, Directum RX, Мегаплан, BPMSoft, Creatio, CRM Руководитель, СВОД-СМАРТ, Web-торги КС, ОЛИМПОКС, БАРС.Web-Своды, INDIGO, IntraService, Термидеск, Svace, Gramax, FOQUZ, eDocLib, Blitz Identity Provider, ESIA Bridge, Naumen SMP, Knomary TMS, RuDesktop, AutoGRAPH Web, TrueConf Server, UserGate NGFW, АПКШ Континент, ViPNet Coordinator, MikoPBX, CommuniGate Pro, Angie, AVReg, DIAFAN.CMS, Netcat CMS, Webasyst, Shop-Script.
- **Зарубежные / OSS веб-продукты и инструменты с BDU-only записями:** Metabase, Gitea, Zulip Server, Apache Pinot, Netmaker, Nightingale (n9e), Password Pusher, Photonic, Rejetto HFS, Sonatype Nexus, Adminer, MobSF, Odoo, MediaCMS, Elementor, FUDforum, 3x-ui, JasperReports Server, nginx-module-vts, TeamPass, Cacti, Ivanti/Pulse Connect Secure, Moxa MXview, FatPipe MPVPN, Atlassian Confluence, Adobe ColdFusion, IBM WebSphere, aiohttp, OpenResty, PHP, Samba, OpenSSL и др.
- **Сетевые устройства с точным определением модели и версии прошивки:** 17 моделей Zyxel ZLD (`USG40/40W/60/60W/110/210/310/1100/1900/2200/2200-VPN/20-VPN/20W-VPN`, `NXC2500/5500`, `UAG2100/4100`) и 17 моделей NETGEAR (`R7000`, `R7800`, `R8000`, `R6400`, `R6700v3`, `R7500v2`, `R6230`, `XR300`, `DC112A`, `RBR20/50`, `RBS20/50`, `D3600/6000/6100/7800`).

## Как использовать

Файлы в `data/` и `whatweb-plugins/` можно подключать напрямую в свой сканер, синк БДУ или пайплайн обработки `vulxml.zip` (через raw URL GitHub, git submodule или релизный тег):

1. **Маппинг `vulxml.zip`** (`data/bdu-product-mapping.json`) — рекомендуемый порядок разрешения `<vulnerable_software><soft>`:
   1. точный `<registry_number>` (`registryNumbers`);
   2. точное совпадение `<name>` в нижнем регистре (`exactNames`) с проверкой `vendorPatterns` (записи с `vendorPatterns` имеют приоритет над записями без него);
   3. подстрочное совпадение (`productPatterns`) с проверкой `vendorPatterns`;
   4. fallback на чистый ASCII `<bducpe>` против каталога известных прикладных продуктов.
2. **Пассивный HTTP-фингерпринтинг** (`data/http-fingerprints.json`): применяйте правила `header` и `body` к ответам `GET /` — все правила отдают канонический `cpe:2.3:a:...` и первую группу захвата как версию.
3. **Условные GET-пробы** (`data/conditional-probes.json`): выполняйте `GET <probePath>` строго в пределах того же `origin` и лимита `maxBodyBytes`, только если корневой ответ совпал с `rootTrigger`.
4. **WhatWeb:** скопируйте нужные `.rb` из `whatweb-plugins/` в каталог плагинов WhatWeb и запускайте в пассивном режиме `-a 1`.

## Нужна помощь сообщества (продукты без публичных стендов)

Следующие веб-продукты с заметным числом BDU-only уязвимостей разворачиваются преимущественно в закрытых корпоративных/ведомственных контурах, поэтому для них нет подтверждённых публичных HTTP-маркеров. Если у вас есть легальный доступ к стенду или официальному описанию HTTP-ответов (без клиентских доменов и секретов), будем очень рады PR:

- **MFlash** (19 БДУ, реестр `2519`)
- **PT Application Inspector / PT Sandbox / PT MultiScanner** (12+4+4 БДУ)
- **Апекс-ВУЗ** (10 БДУ, реестр `10030`)
- **SimpleOne ITSM / Platform** (6 БДУ, реестр `6870`)
- **VK WorkMail** (6 БДУ)
- **Avanpost IDM** (6 БДУ, реестр `1288`)
- **РЕД АДМ** (5 БДУ)
- **Интернет Контроль Сервер (ИКС)** (4 БДУ, реестр `322`)
- **Documino** (4 БДУ, реестр `5137`)
- **MOTIVITY** (4 БДУ, реестр `9078`)
- **Телеком MG** (26 БДУ, реестр `4803`)
- **Eltex SMG** (`SMG-1016M`, `SMG200/500/2016/3016`)

## Проверка локально

```bash
python3 scripts/validate.py
ruby -c whatweb-plugins/*.rb
```

## Как помочь проекту

См. [CONTRIBUTING.md](CONTRIBUTING.md) — принимаем PR с новыми продуктами БДУ ФСТЭК, уточнёнными HTTP-сигнатурами, условными пробами, оценщиками статики и WhatWeb-плагинами.

## Лицензия

[MIT](LICENSE)

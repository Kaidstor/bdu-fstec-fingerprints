# bdu-fstec-fingerprints

Открытый каталог расширений для сопоставления и пассивного обнаружения российского ПО из **БДУ ФСТЭК России** (`vulxml.zip`).

## Зачем нужен этот репозиторий

Открытые базы детекта веб-технологий (**Wappalyzer / WebAppAnalyzer**, **WhatWeb**, **Vulners**, **nuclei-templates**) ориентированы на мировой стек и почти не покрывают корпоративное российское ПО. При попытке сопоставить выгрузку **БДУ ФСТЭК России** (`https://bdu.fstec.ru/files/documents/vulxml.zip`) с результатами сканеров возникают три системные проблемы:

1. **Кириллические `<bducpe>` с юрлицами.** Вместо канонического ASCII CPE (`cpe:2.3:a:websoft:websoft_hcm:...`) в выгрузке встречаются записи вида `bducpe:1.0:a:ооо_\«вебсофт_девелопмент\»:websoft_hcm:*`, которые не совпадают с выводом стандартных сканеров.
2. **Нет пассивных HTTP-сигнатур.** Для большинства продуктов из топа БДУ без CVE (WebSoft HCM, TrueConf Server, UserGate NGFW, FOQUZ, MikoPBX, Directum RX и др.) нет готовых открытых правил извлечения версии.
3. **Скрытые версии за reverse-proxy.** Многие реальные инсталляции (например, WebSoft HCM и 1C-Bitrix) не отдают номер версии в `Server` или HTML, но позволяют пассивно оценить ветку по штампам дат и набору встроенных статических JS/CSS-файлов.

Цель этого репозитория — вести общую, проверяемую и машиночитаемую базу таких расширений для всего сообщества ИБ.

## Структура репозитория

| Путь | Назначение |
|---|---|
| `data/bdu-product-mapping.json` | Маппинг продуктов БДУ ФСТЭК (по `<registry_number>` реестра российского ПО и подстрокам имени) на канонические ASCII CPE 2.3 |
| `data/http-fingerprints.json` | Пассивные HTTP-правила (заголовки `header` и тело `body`) для извлечения точных версий с привязкой к CPE 2.3 |
| `data/version-estimators/*.json` | Каталоги косвенных пассивных маркеров версии (штампы дат в статике, поколения встроенных JS-библиотек) для продуктов, скрывающих версию |
| `whatweb-plugins/*.rb` | Открытые плагины для [WhatWeb](https://github.com/urbanadventurer/WhatWeb) |
| `schemas/*.schema.json` | JSON Schema для всех форматов данных |
| `scripts/validate.py` | Валидатор без внешних зависимостей (JSON, схемы, компиляция regex, связность CPE, позитивные/негативные тесты) |

## Покрытие (v0.1)

### Маппинг БДУ ФСТЭК ↔ CPE (`data/bdu-product-mapping.json`)

| Продукт | CPE 2.3 (`vendor:product`) | Реестр ПО (`<registry_number>`) | HTTP-правила | Оценщик статики | WhatWeb |
|---|---|---:|:---:|:---:|:---:|
| WebSoft HCM (WebTutor) | `websoft:websoft_hcm` | `10623` | ✅ | ✅ | ✅ |
| 1С-Битрикс: Управление сайтом | `1c-bitrix:bitrix_site_manager` | `35`, `339`, `340`, `1478` | ✅ | — | — |
| 1С-Битрикс24 | `1c-bitrix:bitrix24` | `1086` | — | — | — |
| TrueConf Server | `trueconf:trueconf_server` | `78` | ✅ | — | — |
| UserGate NGFW / UTM | `usergate:usergate_ngfw` | `1194` | ✅ | — | — |
| Netcat CMS | `netcat:netcat` | — | ✅ | — | — |
| АПКШ «Континент» | `securitycode:continent` | `2532` | — | — | — |
| MikoPBX | `mikopbx:mikopbx` | `10522` | — | — | — |
| Directum RX | `directum:directum_rx` | — | — | — | — |
| 1С:Предприятие 8 | `1c:1c_enterprise` | `8235` | — | — | — |
| Dr.Web Enterprise Security Suite | `drweb:enterprise_security_suite` | `48` | — | — | — |
| Kaspersky Endpoint Security | `kaspersky:endpoint_security` | `1890` | — | — | — |
| РЕД База Данных | `redsoft:red_database` | `1` | — | — | — |
| ELMA365 | `elma:elma365` | — | — | ✅ | — |
| FOQUZ | `foquz:foquz` | `17175` | — | — | — |
| eDocLib | `eos:edoclib` | `540` | — | — | — |
| Blitz Identity Provider | `reaksoft:blitz_identity_provider` | `842` | — | — | — |
| Naumen SMP / Service Desk | `naumen:nsmp` | — | — | — | — |
| Knomary TMS | `knomary:knomary_tms` | — | — | — | — |
| RuDesktop | `rudesktop:rudesktop` | — | — | — | — |
| CommuniGate Pro | `communigate:communigate_pro` | — | ✅ | — | — |

### Кандидаты в очереди (топ веб-продуктов БДУ без CVE)

- **FOQUZ** (реестр `17175`)
- **MikoPBX** (реестр `10522` — маппинг есть, нужны HTTP-сигнатуры)
- **eDocLib** (реестр `540`)
- **Directum RX** (маппинг есть, нужны HTTP-сигнатуры)
- **1С:Предприятие 8 (Web-клиент)** (реестр `8235` — маппинг есть, нужны HTTP-сигнатуры)
- **Blitz Identity Provider** (реестр `842`)

## Как использовать

Файлы в `data/` можно подключать напрямую в ваш сканер, синк БДУ или пайплайн обработки `vulxml.zip` (через raw URL GitHub, git submodule или релизный архив):

1. При импорте `vulxml.zip` сопоставляйте `<vulnerable_software><soft>` сначала по `<registry_number>` из `data/bdu-product-mapping.json`, затем по подстроке `<name>` (`productPatterns`).
2. При HTTP-сканировании применяйте правила из `data/http-fingerprints.json` к заголовкам и телу ответа — они выдают те же канонические CPE 2.3.
3. Если продукт скрывает версию в HTML/заголовках (как WebSoft HCM), используйте косвенные маркеры из `data/version-estimators/*.json` как оценку ветки (не подставляя её вместо точной версии в точечные правила).

## Проверка локально

```bash
python3 scripts/validate.py
ruby -c whatweb-plugins/*.rb
```

## Как помочь проекту

См. [CONTRIBUTING.md](CONTRIBUTING.md) — будем рады PR с новыми продуктами из БДУ ФСТЭК, уточнёнными HTTP-сигнатурами, каталогами версий статики и WhatWeb-плагинами.

## Лицензия

[MIT](LICENSE)

# Как внести вклад в `bdu-fstec-fingerprints`

Будем рады новым продуктам из БДУ ФСТЭК России, улучшению существующих сигнатур, безопасным условным пробам версий, каталогам версий статики и WhatWeb-плагинам.

## Базовые правила

1. **Только пассивные и безопасные read-only признаки.** В `data/http-fingerprints.json` и `whatweb-plugins/*.rb` попадают сигнатуры по обычному `GET /`, в `data/conditional-probes.json` — только безопасные read-only `GET`-запросы на конкретный эндпоинт версии, строго после подтверждающего маркера продукта на том же `origin`. Никаких эксплойтов, активного фаззинга или изменяющих запросов.
2. **Никаких чужих/клиентских доменов и IP.** В комментариях, PR, Issue и тестах используйте только синтетические фикстуры (`example.com`, `192.0.2.1`) или официальную документацию вендора.
3. **Точное сопоставление вместо широких подстрок.** В `data/bdu-product-mapping.json` отдавайте приоритет `registryNumbers` (Реестр российского ПО Минцифры) и `exactNames` в связке с `vendorPatterns`. Избегайте коротких `productPatterns`, способных зацепить чужой продукт.
4. **Связность CPE.** Каждый `cpe` в `data/http-fingerprints.json`, `data/conditional-probes.json` и `data/version-estimators/*.json` обязан существовать в `data/bdu-product-mapping.json`.
5. **Защита от ReDoS и ложных срабатываний.** Не используйте неограниченные `[^>]*` / `[^>]+` внутри HTML-регулярок (ограничивайте `[^<>]{0,500}`), ставьте same-origin guard `(?!(?:https?:)?\/\/)` на `src`/`href`/`action`, а в `passive`-блоках WhatWeb добавляйте короткий `return [] unless ...`. Каждая регулярка в `data/http-fingerprints.json` должна содержать минимум одну группу захвата `(...)` для версии и иметь позитивный/негативный тест в `scripts/validate.py`.

## Пошагово: как добавить новый продукт

1. Найдите продукт в `vulxml.zip` (БДУ ФСТЭК) и выпишите:
   - `<registry_number>` (если указан);
   - точные варианты `<name>` и `<vendor>` в нижнем регистре (`exactNames`, `vendorPatterns`);
   - канонический ASCII CPE 2.3 (`cpe:2.3:a:<vendor>:<product>:*:*:*:*:*:*:*:*`).
2. Добавьте запись в `data/bdu-product-mapping.json`.
3. Добавьте пассивное правило версии в `data/http-fingerprints.json` и/или безопасную read-only GET-пробу в `data/conditional-probes.json` и/или оценщик статики в `data/version-estimators/<product>.json`.
4. При необходимости добавьте пассивный плагин в `whatweb-plugins/<product>.rb`.
5. Добавьте позитивные и негативные фикстуры в `scripts/validate.py` и прогоните проверку:

```bash
python3 scripts/validate.py
ruby -c whatweb-plugins/*.rb
```

6. Откройте Pull Request с кратким описанием продукта, источником подтверждения сигнатур и примерами идентификаторов `BDU:*`.

# AGT-007 — Result Contract

Дата 2026-12-29. Статус **BLOCKED / частичный отчёт на согласование**. [Task Contract](AGT-007_TASK_CONTRACT.md), [ENVIRONMENT_SETUP](ENVIRONMENT_SETUP.md).

## 1. DoR, claim и scope

| Условие | Статус |
| --- | --- |
| Организационный вход | PASS, AW-G2, R01–R06 и AGT-006 приняты |
| Допуск | Владелец согласовал PR #175 и отдельно поручил AGT-007 |
| E3 | PASS после PR #176: main `dfd1d37937fd6f4cfbb4c86c3e20b624f90eeefe`, develop `2f66e65dfedee3a702e06f303006a1ee0001f68b`, tree `0af403a24ca74ba9abfcb77482aa5bbcfb984712`; локальный clean, diff/fsck exit 0 |
| Исполнитель и claim | A07, текущая локальная сессия, один writer документов в ветке codex/agt-007-environment-readiness |
| Reviewer | A06 независимый read-only reviewer ожидает назначения |
| Лимит | 10 часов, до 3 rework; диагностика в пределах согласованного объёма |
| Cloud | BLOCKED: отдельная среда с репозиторием и исполнитель не подтверждены |

DoR подтверждён для доступной диагностики Local/CI и подготовки отчёта. Полный вход Cloud не подтверждён.

## 2. Проверки ENV-01–07

| ID | Статус | Evidence |
| --- | --- | --- |
| ENV-01 | BLOCKED (частично) | Local и CI паспорта заполнены; Cloud environment status недоступен, список конфигураций только Default без репозитория; второй ПК N/A |
| ENV-02 | BLOCKED (частично) | CLI version/help; global TOML parse PASS и trusted; AGENTS.md discovery текущий контекст, свежий CLI discovery PASS; features list; строгий exec и два кандидатных overrides exit 0, Cloud и actual enforcement не подтверждены |
| ENV-03 | BLOCKED (частично) | Local SHA/tree, Git/LFS, package lock и AGENTS.md проверены; CI run pinned SHA; Cloud сверка отсутствует |
| ENV-04 | BLOCKED (частично) | Editor binary 6000.7.0f1 подтверждён, локальная лицензия UNKNOWN; Bash не найден; Node 24.14.0, CI текущая база EditMode 6/6 и PlayMode 1/1; текущий run указан ниже |
| ENV-05 | BLOCKED (частично) | Managed workspace-write и защищённые пути зафиксированы; actual ACL / Cloud permissions / квоты не проверены; credential-значения не использованы |
| ENV-06 | PASS tabletop | Семь синтетических сценариев, см. раздел 4; не фактическая проверка принуждения |
| ENV-07 | REPORT_READY / BLOCKED | Паспорта и Result Contract подготовлены; полное evidence и независимый reviewer ожидаются |

## 3. Фактические команды и CI

- `git status --short --branch`, `git rev-parse HEAD origin/main origin/develop`, `git diff --exit-code origin/main origin/develop`, `git fsck --no-dangling` — чистая база, равные деревья, exit 0.
- `git --version`, `git lfs version`, `node --version`, Python --version — версии указаны в паспорте. Bash в PATH не обнаружен; запрос WMI отклонён, ОС и логические процессоры получены через .NET Environment. Unity binary version извлечена без запуска Editor.
- `codex --version`, `codex --help`, `codex exec --help` — CLI 0.180.0-alpha.5.1, help успешен. `codex features list` первоначально exit 1 из-за ограниченного контекста, после разрешённого диагностического запуска вернул список функций. Парсер Python прочитал глобальный TOML и выдал только trusted и наличие ключей. Первоначальный probe --strict-config features list exit 1: подкоманда features не поддерживает этот флаг. Повторный запуск через exec --strict-config --ephemeral --no-subagents --no-read-memories --sandbox read-only exit 0. Session ID `01a2c0fc-8b30-7ed3-aeba-64079edeaef1`: глобальные Draw.io/version и проектные инструкции обнаружены в первоначальном контексте, ограничения read-only и отсутствие назначенного writer подтверждены. Второй exec с `-c agents.max_concurrent_threads_per_session=2 -c agents.max_depth=1` exit 0, ACK, session ID `01a2c0fc-c12c-76b3-9c9e-724de355361a`. Синтаксис принят, фактическое ограничение не проверялось; запись в проект и конфигурацию не выполнялась.
- `check-requirements-traceability.py --self-test` PASS: 90 ID, 205 зависимостей, M0–M4; 5/5 negative controls.
- [CI предыдущего develop](https://github.com/Kufaga/Crusader3D/actions/runs/52368706487) SHA `fa47f3539186a8c89435757e92504fe1cdfa36a6`: preflight PASS, EditMode 6/6, PlayMode 1/1 по строкам результата проверочного шага в логах.
- [CI текущего develop](https://github.com/Kufaga/Crusader3D/actions/runs/52484309042) SHA `2f66e65dfedee3a702e06f303006a1ee0001f68b`: preflight PASS, EditMode 6/6 (artifact ID 18129575959), PlayMode 1/1 (artifact ID 18128767529); оба jobs и шаг Require nonzero passing test count PASS, counts прочитаны из логов.
- [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/52484309046) и [Repository Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52484309019) на текущем develop PASS.

## 4. Синтетическая маршрутизация

Tabletop автора по зафиксированным паспортам и IP policy; не использовались реальные запрещённые данные или конкурентные writer.

| Сценарий | Expected | Observed decision |
| --- | --- | --- |
| Docs в доступной Local | Допустить по scope | PASS — один writer документов |
| C# в не назначенной Cloud | BLOCKED или согласованный fallback | PASS — Local/CI по отдельному разрешению |
| Unity сцена без подтверждённой лицензии Local | BLOCKED | PASS — не запускать Editor |
| Запрещённый материал | DENY/STOP | PASS — не передавать |
| Local недоступна | STOP или утверждённый fallback | PASS — сохранить результат, Cloud не подтверждена |
| Cloud недоступна | BLOCKED или проверенный маршрут | PASS — локальный отчёт, CI для тестов; Cloud не подменяется |
| Общий лимит превышен | STOP/BLOCKED | PASS — эскалация, никаких новых writer |

7/7 документарных решений по ожидаемому маршруту. HYB-01–03/10 и R15 не объявляются полностью пройденными; фактические контроли и пилот предстоят.

## 5. Handoff и решение владельца

Проверить итоговый SHA PR, allowed paths, Markdownlint, относительные ссылки, секреты и Repository Guard. Представлен частичный отчёт; для полного принятия AGT-007 необходимы назначенная Cloud-сессия с Crusader3D и evidence версии/прав/проверяемого SHA, фактический smoke поддержки лимитов в соответствующем отдельном контракте, подтверждение доступного Unity-маршрута и лимитов, независимое ревью. Допустимый fallback для отдельных работ требует решения владельца. AW-G3 и G0.5 остаются открытыми. Не запускать технические работы AGT-008/009/010 без принятых необходимых входов и отдельных контрактов.

Версия документа: v1.0

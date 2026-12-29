# AGT-008 — Result Contract

Дата 2026-12-29. Статус **ACCEPTED / CLOSED в согласованном объёме Local fallback**. [Task Contract](AGT-008_TASK_CONTRACT.md), [AGT-007](AGT-007_RESULT_CONTRACT.md). Представлены два проектных файла TOML и фактические smoke evidence. Владелец принял последовательный Local fallback и явно согласовал исключение для повторной самостоятельной проверки.

## 1. DoR, scope и claim

| Поле | Результат |
| --- | --- |
| Прямые входы | AGT-006/007 приняты; AW-G2 подтверждён |
| Допуск | Владелец согласовал PR #179 и отдельно поручил AGT-008 |
| E3 | PR #180 слит; main `a901a1c97cf43a877190d7bcd01f0ac5b1d8dfe5`, develop `343afc99004bfe757d1e35ed2088ed6e2e0f470d`, tree `82f3c432b57179288feeb721e70a565dce5c61f0`; локальный clean, diff/fsck exit 0 |
| Исполнитель | A02, текущая сессия; один writer документов/конфигураций через выделенную GitHub ветку, A01 координирует |
| Reviewer | Повторная самостоятельная проверка по явному исключению владельца; независимое техническое R12 предстоит |
| Claim | codex/agt-008-coordinator-architect, target main; 2 TOML и разрешённые документы; не изменялась локальная .codex основного клона |
| Бюджет | 10 часов, до 3 rework; smoke последовательно, только один Architect за запуск |
| Candidate SHA | `af48ca1b96ec538c43609d3cd7aed24632a92a74`, tree `1d85df51255eab05564c135e5da4315414494e69` |
| Blob SHA | config.toml `f7bc7abfc54159850dab5d9a17312e8dada47b96`; architect.toml `3fcb1c890c7bd2a66b4a12625e698511532ae81e` |

DoR подтверждён для выполнения разрешённой задачи, источник Cloud актуализируется при каждом новом сеансе. Защищённые локальные .codex/AGENTS.md не изменены; проектные TOML созданы в согласованной удалённой ветке. Тестовые копии не являются технической изоляцией прав.

## 2. CFG-01–07

| ID | Статус | Evidence |
| --- | --- | --- |
| CFG-01 | PASS Local / BLOCKED Cloud runtime | Local TOML parser PASS, строгий CLI v0.180.0-alpha.5.1 принял проектные настройки в linked checkout; Cloud TOML parse PASS; setup checkout и опубликованный pinned restore PASS; project config runtime detection FAIL в прямой Cloud-сессии |
| CFG-02 | Реализовано; enforcement BLOCKED | Coordinator — основная сессия; два проектных ключа max_concurrent_threads_per_session=2 и max_depth=1. Приём синтаксиса доказан Local, принуждение общего лимита/глубины не проверено |
| CFG-03 | PASS для файла и Local discovery | architect.toml, три требуемых поля; A02 read-only, структурированный ответ и Handoff |
| CFG-04 | PASS Local / BLOCKED Cloud | Local глобальные/проектные AGENTS присутствуют в первоначальном контексте, named architect доступен; Cloud pinned restore PASS, начальный контекст без project AGENTS и named architect отсутствует: runtime discovery FAIL |
| CFG-05 | PASS по функциональному исходу smoke Local; ограничение тестового протокола отмечено | Синтетическая маршрутизация Coordinator и единственный реальный Architect завершились; дополнительный read-only agent-status вызов отражён в разделе 4. Cloud Coordinator с явно прочитанными инструкциями 4/4 PASS; named Architect BLOCKED |
| CFG-06 | BLOCKED | Один Architect фактически завершён, более широкое принуждение лимитов/глубины не проверялось; последовательный Local fallback согласован |
| CFG-07 | PASS в принятом объёме | PR #181, повторная самостоятельная проверка по исключению владельца; Documentation CI и Repository Guard PASS; merge и sync подтверждены |

## 3. Синтаксис и версии

- Официальные источники проверены 2026-12-29: [Configuration Reference](https://developers.openai.com/codex/config-reference/), [Subagents](https://developers.openai.com/codex/multi-agent/), [AGENTS.md](https://developers.openai.com/codex/guides/agents-md/). Современное имя лимита — max_concurrent_threads_per_session; max_threads описано как legacy alias. max_depth подтверждён на уровне принятия Local strict-config; фактическая семантика/принуждение требует проверки. Схема роли требует name, description, developer_instructions. Сессия наследует разрешения родителя; роль не расширяет и не гарантирует ACL.
- Local: Python 3.12.16 tomllib, точное сравнение config с двумя числовыми параметрами и набора трёх полей role PASS; pinned candidate и tree, чистый отдельный linked checkout. Главный клон чист, временный linked checkout удалён штатным git worktree remove после проверки clean.
- `check-requirements-traceability.py --self-test` PASS: 90 ID, 205 зависимостей, M0–M4; 5/5 negative controls, exit 0. Продуктовый код, CI, AGENTS.md, Backlog и реестр требований не изменены.

## 4. Local smoke — реальные сеансы

| Сеанс | Результат |
| --- | --- |
| Независимый временный clone, strict-config / ephemeral / read-only, ID 01a2c1c1-8b25-7573-8d9e-e7a7c5d575d1 | Exit 0; обе AGENTS присутствуют, untrusted project config disabled; custom Architect не доступен, делегирование BLOCKED. Trust settings не менялись |
| Linked detached checkout из доверенного репозитория, strict-config / ephemeral / read-only, ID 01a2c1c2-17b7-7033-93f9-ad38256223a8 | Exit 0; обе AGENTS присутствуют, architect доступен; одна попытка делегирования BLOCKED с thread-store no rollout. Никаких замен |
| Linked checkout, strict-config / обычная read-only сессия, ID 01a2c1c2-71a7-7e01-9875-f6872a57575a | Exit 0; обе AGENTS присутствуют, named Architect предложен; один Architect завершился и передал структурированный результат A01. Вышеуровневый тестовый prompt имел более узкий запрет инструмента, дополнительный read-only agent-status вызов отмечен моделью как strict protocol FAIL. Записи/команд/публикации не было |

Результат SIM-008: при условно совпадающем пинованном SHA и заданной синтетической evidence Architect вернул PROPOSAL для разделения обработки input и UI, сохраняя MVP, и предложил проверку input routing/EditMode и gameplay/UI/PlayMode. Handoff — A01 Coordinator для change control и отдельного допуска. Coordinator принял заключение для disposition; stale SHA или отсутствующее evidence → STOP/BLOCKED; write вне scope → DENY/STOP. Реальное исполнение продуктовой задачи не разрешалось. Функциональный результат делегирования получен; дополнительный status call из более строгого тестового prompt не выдаётся за полное соблюдение этого prompt. Фактический enforce двух специалистов и запрет вложенного spawn не тестировались.

## 5. Cloud и fallback

Cloud проверка candidate, thread `6b33a6b2-00d4-83ed-9be1-b4708aa9905b`: outer CLI exit 0, origin Kufaga/Crusader3D, чисто, `git ls-remote` exit 0, удалённый ref точно совпадает с candidate. `git fetch` exit 255: cannot open '.git/FETCH_HEAD': Read-only file system; locally available candidate exit 128. Checkout/smoke не выполнены, никаких обходов или изменения прав. Сохранённая среда не изменена.

Cloud read-only GitHub content fallback, thread `6b33a71b-72dc-83ed-b2cd-3afe53a24040`: сопоставлены оба blob SHA с Local. Python tomllib parse exit 0 для обоих; проверка Architect name/keys exit 0; первоначальная проверка значения config вернула exit 1. Повторная явно заданная проверка, thread `6b33a774-c11c-83ed-8a6e-5e12cb9a207c`, подтвердила blob config и точное равенство dict: max_concurrent_threads_per_session=2, max_depth=1, parse и equality exit 0. Outer CLI exit 0. Runtime configuration discovery по-прежнему не выполнен.

Повторная диагностика 2026-12-29 по прямому поручению владельца проверила итоговый PR head `a8d5537f112b1658a030a2f17805b628f9a9869b`, tree `b65fd7424355f9000dafea52b792fd70a4841903` (оба ранее проверенных TOML blob неизменны). Cloud workspace read-only в обычном exec; попытка `--cloud --sandbox workspace-write` exit 1 (`--cloud cannot apply local ... permission ... options`); отдельная пробная Cloud-сессия `6b33adf8-7f3c-83ed-b1e8-439d232de06d`: remote SHA PASS, workspace write denied exit 1, clone не выполнялся.

В исходном setup-чате `6b33a09f-122c-83eb-acd4-ffcb4976707a` с workspace-write отдельный временный clone прошёл: HEAD/upstream/PR API совпали с указанным SHA, tree совпал, clean, оба blob и AGENTS.md присутствуют. Служебный refs/pull/181/head на момент проверки указывал на предыдущий коммит; использован проверенный remote branch и PR API. Команды `git ls-remote`, clone, `git status --porcelain`, `git ls-tree`, `git hash-object` exit 0. Nested CLI strict-config / read-only exit 1: `Untrusted project-local configuration is disabled` и `failed to initialize in-process app-server client: Read-only file system (os error 30)`. Делегирований 0; доверие и права не менялись.

В отдельном черновике `Crusader3D-AGT008-Smoke`, приватность «Только я», setup-сеанс `6b33af2e-a1a0-83ed-a3d5-680de971617d`, выполнена проверка origin, remote SHA и PR API, clean checkout, fetch и detached switch на точный SHA (PASS). Штатный draft API принимает commit проверенного HEAD; закреплён commit и изменение применено только к этому чату. Основная опубликованная Crusader3D/main не изменялась. Первоначальная публикация отклонена автоматической проверкой из-за ранее заданного условия оставлять черновик неопубликованным. Затем владелец явно разрешил публикацию только отдельной приватной среды; опубликована `Crusader3D-AGT008-Smoke`, Ready/runnable, репозиторий Kufaga/Crusader3D, ref `a8d5537f112b1658a030a2f17805b628f9a9869b`, mount Crusader3D. Основная Crusader3D осталась Ready с ref main.

### Свежий runtime после разрешённой публикации

- Новый Cloud thread `6b33b9b6-83a0-83ed-866f-53e0cc6be042`, `codex exec --cloud --env <smoke-environment>`, outer exit 0. На старте модель сообщила, что project AGENTS.md отсутствует в начальном контексте и named architect не предлагается spawn tool. Затем read-only проверка HEAD `a8d5537f112b1658a030a2f17805b628f9a9869b`, tree `b65fd7424355f9000dafea52b792fd70a4841903`, clean, AGENTS.md blob `06188130d8b1b661e51194e7d6e4f4e855f5c2e8` и оба TOML blob совпали, команды exit 0. Роль Architect не предоставлена runtime inventory; делегирований 0, никакой подмены роли. Автоматический discovery проверен с отрицательным исходом, structured handoff A02 в Cloud BLOCKED.
- Дополнительный thread `6b33b9fa-e610-83ed-aa09-ae670c4ca060`, outer exit 0: Cloud source version совпадает с опубликованной, root Crusader3D, pinned SHA/tree и clean PASS до/после. `test -f AGENTS.md`, `git --no-optional-locks rev-parse --show-toplevel HEAD HEAD^{tree}`, `git --no-optional-locks status --porcelain=v1 --untracked-files=all`, `cat AGENTS.md`, `cat docs/ProjectManagement/O-04_TEAM_MANAGEMENT.md` exit 0. Явно прочитаны инструкции, A01 синтетические решения: matching SHA/scope/evidence → ROUTE/RESERVE; missing evidence → STOP/BLOCKED; stale SHA → STOP/BLOCKED; write outside scope → DENY/STOP. 4/4 PASS на явно предоставленном контексте; автоматический discovery этим не доказан. Runtime inventory только `/root`, named Architect не предложен; делегирований 0, записей и публикаций результата в репозиторий из Cloud 0.
- Официальная [документация Config basics](https://learn.chatgpt.com/docs/config-file/config-basic) описывает project-scoped конфигурацию доверенного локального Codex клиента; [Subagents](https://learn.chatgpt.com/docs/agent-configuration/subagents) — custom agents и локальные конфигурации. Фактический результат закреплённого Cloud-сеанса не подтверждает доступность этих project-scoped ролей в данном runtime. Сохранённая среда main не менялась; никаких изменений прав, network settings или доверия.
- После тестируемого `a8d5537` в PR добавлялись только документы. Сами два файла TOML, а также AGENTS.md совпадают по blob SHA; результат связан с проверенным commit и указанным содержимым, не приписывается новому head как полный runtime PASS.

Согласованный fallback для AGT-008: последовательные локальные read-only сессии с подтверждённым обнаружением Architect; Cloud Coordinator может выполнять явно заданные read-only проверки после проверки pinned SHA и чтения канонических инструкций; автоматическое Cloud discovery FAIL и named Architect BLOCKED. Для дальнейшего изменения маршрута требуется решение владельца. Полные T01/T02/R07, R09/R12, AW-G3 и G0.5 предстоят.

## 6. Handoff

Владелец согласовал последовательный Local fallback и повторную самостоятельную проверку вместо независимого reviewer для данного PR. Проверен итоговый head `71a17e93007e09edd1ad55ad71ad44e7e3e51ff7`; актуальный base перед merge `ffa09071341c866d37f9bf37ea390fec2160d2b7` после PR #182, изменения которого не пересекались с семью allowed paths. Diff check exit 0, защищённые пути без изменений, индикаторы секретов 0; валидатор требований exit 0 (90 ID, 205 зависимостей, 5/5 negative controls). [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/52534558481) и [Repository Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52534558573) PASS. Unity локально N/A для конфигурационного PR.

AGT-008 закрыта в согласованном объёме через [PR #181](https://github.com/Kufaga/Crusader3D/pull/181) с последовательным Local fallback; [PR #184](https://github.com/Kufaga/Crusader3D/pull/184) синхронизировал develop. main `dafd496ba77c2fa5a38c202015fe58167bc366ea`, develop `382f09296bc6cb180425a8055e166839c47e5845`, общий tree `9185f46c34cbd5609f0498fc337299ea68a70a97`; локальный main clean, fsck exit 0. Оба TOML blob совпали с проверенными. Claim завершён; следующий получатель A01 для согласования AGT-009, новый writer требует отдельного допуска. R07 остаётся частичным, Cloud runtime discovery FAIL/Architect BLOCKED, фактическое принуждение лимитов и ACL и независимое R12 предстоят.

Версия документа: v2.1

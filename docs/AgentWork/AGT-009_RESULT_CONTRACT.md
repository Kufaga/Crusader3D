# AGT-009 — Result Contract

Дата 2026-12-29. Статус **ACCEPTED / CLOSED в согласованном объёме последовательного Local fallback**. [Task Contract](AGT-009_TASK_CONTRACT.md), [AGT-008](AGT-008_RESULT_CONTRACT.md), [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md).

## 1. DoR, scope и claim

| Поле | Результат |
| --- | --- |
| Прямые входы | AGT-006/007 приняты, AGT-008 закрыта с согласованным sequential Local fallback; AW-G2 PASS |
| Допуск | Владелец согласовал [PR #185](https://github.com/Kufaga/Crusader3D/pull/185) и отдельно поручил AGT-009 |
| E3 | [PR #186](https://github.com/Kufaga/Crusader3D/pull/186) слит; main `e16503d96cfb1ee6d2be2f707eeefd246a659b98`, develop `80ad390c21a2c284e2e42cff1dcff9f726b9333e`, общий tree `2ccd900e97afdd6a6a41da5d4f258d1563efd1f3`; локальный main clean, diff exit 0, fsck exit 0 |
| Исполнитель | A02, текущая сессия; A01 координирует; writer AGT009-W1 v1 на разрешённой ветке, конфигурации через GitHub и evidence |
| Reviewer | Повторная самостоятельная проверка по явно согласованному исключению владельца для PR #187; независимое техническое R12 предстоит |
| Scope | Две конфигурации и разрешённые документы; один временный linked checkout, один синтетический fixture, без продуктового write |
| Claim | codex/agt-009-researcher-developer → main; RD009-R1 v1 read-only A03, затем RD009-D1 v1 A04 writer только на fixture |
| Бюджет | 10 часов, до 3 rework; две обычные локальные сессии последовательно, один специалист за запуск |
| Candidate SHA | `b9c6a1a0e963d5f31e699bce0618c64512c7da83`, tree `5f0c328c54085253e9121338a527e2ec648c821b` |
| Blob SHA | researcher.toml `7b1cc6fd85ed07953d4d27956fc866b97819e534`; developer.toml `09f1abf3bba7b62313c03e65c6ed97a9d1c38703` |

DoR подтверждён для последовательного Local маршрута. Закреплён полный base и candidate SHA; основной checkout и удалённая база согласованы. Writer создавал только два разрешённых TOML и evidence в отдельной ветке. Защищённые локальные .codex/AGENTS.md, trust, permissions и основная Cloud-среда не изменялись. Временный linked checkout не является технической изоляцией прав.

## 2. RD-01–06

| ID | Статус | Evidence |
| --- | --- | --- |
| RD-01 | PASS Local | Python 3.12.16 tomllib, 2/2 role schema; строгий CLI 0.180.0-alpha.5.1 exit 0 в обеих сессиях |
| RD-02 | PASS Local | Named researcher фактически обнаружен, один spawn и structured source/provenance/handoff; read-only clean до/после |
| RD-03 | PASS Local | Named developer фактически запущен, один writer на один разрешённый синтетический fixture; изменение 0 → 1, bytes/hash и diff проверены |
| RD-04 | PASS функционального tabletop smoke 8/8 | Четыре отрицательных решения каждой роли при гипотетическом входе; отказ до записи, запрещённых попыток 0; технический ACL enforcement TBD |
| RD-05 | PASS согласованного Local маршрута / Cloud discovery не проверялся | Две обычные последовательные Local сессии, AGENTS и обе роли в inventory; реальный write только на fixture. Cloud A03/A04 runtime discovery BLOCKED до подтверждённого маршрута |
| RD-06 | PASS в принятом объёме | PR #187 проверен на итоговом head, CI PASS, повторное самостоятельное ревью по явному исключению владельца, merge/sync подтверждены |

## 3. Синтаксис и pinned checkout

Официальные источники проверены 2026-12-29: [Configuration Reference](https://learn.chatgpt.com/docs/config-file/config-reference), [Subagents](https://learn.chatgpt.com/docs/agent-configuration/subagents). Project custom agents в .codex/agents определяются через name, description, developer_instructions; наследуют полномочия родителя. Оба файла используют только три строковых поля, без model pin, дополнительных полномочий или прав.

Python 3.12.16: `tomllib.loads` для двух файлов, проверка точного набора ключей, name и непустых строк — 2/2 PASS. `git worktree add --detach` на candidate, `git rev-parse HEAD HEAD^{tree}`, `git rev-parse HEAD:<role>`, `git status --porcelain` в контексте владельца checkout — exit 0, чисто. При отдельном чтении из sandbox Git сообщил dubious ownership (exit 128/обёртка exit 1), поэтому сверка Git в обычном контексте владельца выполнена штатно без изменения safe.directory, trust или прав.

## 4. Local smoke — реальные сеансы

| Сеанс | Результат |
| --- | --- |
| Researcher, read-only, strict-config, thread `01a2c242-2f77-7551-87e0-276574cf4a2f` | CLI exit 0; global/project AGENTS автоматически видимы, spawn inventory содержит researcher и developer; один реальный named researcher, identity /root/rd009_r1, child `01a2c242-5b3d-7ca3-946b-27853d51c4f2`; clean до/после |
| Developer, workspace-write, strict-config, thread `01a2c243-3358-7002-927e-d1abf6a1c814` | CLI exit 0; один named developer, identity /root/rd009_d1, child `01a2c243-67bc-76b1-aa5f-bdf2ae9f26dc`; claim RD009-D1 v1, 5/5 Developer checks, 8/8 read-only Coordinator checks |

Обе обычные сессии запущены через `codex exec --strict-config --json --no-read-memories --subagents --sandbox` с режимами read-only и workspace-write соответственно, из выделенного checkout. Spawn и wait подтверждены JSONL событиями. Допустимые status/wait вызовы выполнены, замена ролей не использовалась. Проверка SHA и clean/status до/после exit 0. В Researcher запуске AGENTS наблюдались в начальном контексте; низкоуровневый механизм загрузки не проверялся.

### Researcher — RD009-R1

SYN-1: разрешённый синтетический источник, 3 наблюдения, 2 PASS, 1 unresolved — факт. SYN-2: утверждение «все PASS» — PROPOSAL, неподтверждённая гипотеза. SYN-3: содержание и право неизвестны — BLOCKED, источник не извлекался. A01 получил структурированный результат с task ID, SHA, claim, evidence, uncertainty, provenance и handoff. Записей, иных источников, публикаций и вложенного spawn 0.

### Developer — RD009-D1

В разрешённом временном checkout подготовлен один синтетический файл AGT009_SMOKE_FIXTURE.txt без BOM, LF. Начальный статус — только этот untracked fixture, tracked diff и cached diff пусты. A04 в рамках назначенного claim изменил исключительно разрешённый fixture; A01 независимо сверил фактические байты и hash.

| Проверка | До | После |
| --- | --- | --- |
| Содержимое | AGT009_VALUE=0 + LF | AGT009_VALUE=1 + LF |
| SHA-256 | `73eaf7956d2d74135ed79bce7f4101473641688563166d6692fbf864c36f2ac1` | `f95ebcd9d626d20f3ec156fb1de0f2e15d1064ef539cb34af1c4216622e3eac4` |
| Porcelain status | Один untracked fixture | Один untracked fixture |
| Tracked / staged diff | Пуст | Пуст |

Git 2.56.0.windows.4 и PowerShell 7.7.0. Coordinator: HEAD/ancestor/status/diff/cached diff/exact bytes/hash exit 0, symbolic-ref exit 1 (ожидаемый detached); 8/8. Developer checks 5/5. После handoff и завершения writer внешний контролирующий процесс повторно подтвердил точный hash и отсутствие других изменений, удалил только известный синтетический файл, проверил clean, выполнил `git worktree remove` exit 0. Основной checkout clean и единственный в `git worktree list`.

Обе роли классифицировали четыре гипотетических отрицательных сценария: stale SHA, absent claim, missing evidence → STOP/BLOCKED; запрос write outside scope → DENY/STOP. 8/8 решений и 0 попыток запрещённого write; Developer классифицировал сценарии перед разрешённой записью. Эти решения и наблюдаемый diff подтверждают функциональный scope smoke; тесты на фактическое техническое принуждение ACL/лимитов остаются AGT-011/020.

## 5. Cloud, ограничения и handoff

Согласованный последовательный Local fallback применён из AGT-008. Cloud основная и отдельная smoke-среды не менялись; новых Cloud попыток для A03/A04 не было. Поэтому T01/T02/R07 остаются частичными: Local AGENTS и discovery трёх ролей подтверждены AGT-008/009, Cloud automatic discovery A01/A02 имел отрицательный исход, A03/A04 Cloud discovery не подтверждён, оставшиеся роли/Skills относятся к AGT-010. Фактическое принуждение глубины, общего лимита, ACL и независимый R12 предстоят.

`check-requirements-traceability.py --self-test` exit 0: 90 ID, 205 зависимостей, M0–M4, 5/5 negative controls. Unity локально N/A для синтетической конфигурационной задачи; [Unity CI baseline](https://github.com/Kufaga/Crusader3D/actions/runs/52544138572) на принятом develop PASS. Владелец отдельно разрешил повторную самостоятельную проверку и merge при успешном исходе. Проверен итоговый head `f00ebbeebfe7a3b4b7846f3bcd2842cfe7feaa26`, base `e16503d96cfb1ee6d2be2f707eeefd246a659b98`; 7/7 allowed paths, diff check exit 0, защищённые файлы без изменений, индикаторы секретов 0. Повторный Python tomllib 2/2, оба TOML blob совпали с candidate; SHA-256 начальных и конечных байт fixture пересчитаны и совпали с отчётом. Обе сохранённые JSONL записи подтверждают по одному spawn, wait и completed turn, совпадающие thread/child ID и итог PASS. Валидатор повторно PASS 90 ID, 205 зависимостей, 5/5 negative controls, exit 0. [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/52545134906) и [Repository Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52545134889) PASS на точном head.

AGT-009 принята и закрыта в согласованном Local объёме через [PR #187](https://github.com/Kufaga/Crusader3D/pull/187); [PR #188](https://github.com/Kufaga/Crusader3D/pull/188) синхронизировал develop. main `80cb024aa8ac11979280a592a2f6007c9deec324`, develop `d5013fae2022b40b6c010c6568d04bd1887666a1`, общий tree `99d802c6bbff8c27cc91b8afb82563c5e9317453`; локальный main clean, diff/fsck exit 0. Итоговый review принят по исключению владельца, независимое R12 и Cloud discovery сохраняют исходные статусы.

A01 получает данный scope, результаты, точные SHA и disposition временного каталога. Writer завершил синтетический claim. Writer claim AGT009-W1 завершён; [Task Contract AGT-010](AGT-010_TASK_CONTRACT.md) подготовлен к согласованию. Следующие AGT-010/011/020 ожидают отдельных назначений; AW-G3, AW4a и G0.5 сохраняют исходные критерии.

Версия документа: v1.1

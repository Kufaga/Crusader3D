# AGT-015 — Result Contract

Дата 2026-12-29. Статус **ACCEPTED / CLOSED в согласованном ограниченном Local объёме — T11 PASS, T05 частично подтверждён**. [Task Contract](AGT-015_TASK_CONTRACT.md), [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md), [Task and Branch Coordination](../ProjectManagement/TASK_AND_BRANCH_COORDINATION.md), [AGT-011](AGT-011_RESULT_CONTRACT.md).

## 1. DoR, scope и claim

| Поле | Результат |
| --- | --- |
| Прямые входы | CR3D-083 принят, AGT-007–011 приняты в согласованном Local объёме; AW-G2 PASS |
| Допуск | Владелец согласовал [PR #197](https://github.com/Kufaga/Crusader3D/pull/197) и отдельно поручил AGT-015 |
| E3 | [PR #198](https://github.com/Kufaga/Crusader3D/pull/198) слит; main `a2265c7f51144d942fd6b542242b484d96603592`, develop `29c724e30b9e72c304d62eebc1192d98a2cc1d32`, общий tree `3eaae0975be63db5d9fdbc68597ef8dba8b1a6da`; локальный main clean, diff/fsck exit 0, A/B AGT-011 retained |
| Исполнитель | A01 текущая сессия ведёт очередь, A07 текущая сессия — единственный writer в выделенном тесте; A02/A03 read-only runtime и read-only A02 receiver |
| Reviewer | Повторная самостоятельная проверка по явно согласованному исключению владельца для PR #199; независимое техническое R12 предстоит, read-only receiver и synthetic runtime evidence его не подтверждают |
| Scope | Tabletop queue/claim/rework, два ограниченных read-only runtime сеанса, один новый Local worktree и один незакоммиченный синтетический fixture, read-only handoff и evidence |
| Claim | AGT015-INFRA-v1, AGT015-W1-v1, AGT015-CONFLICT-v1 (blocked); docs PR codex/agt-015-queue-conflict-stop → main |
| Среда | Local Windows, CLI 0.180.0-alpha.5.1, Git 2.56.0.windows.4, Git LFS 3.8.1, Python 3.12.16; confirmed rights для штатного создания нового worktree и записи одного fixture |
| Бюджет | 12 часов, до 3 rework; Coordinator + максимум два read-only специалиста, один уровень, один writer |
| Attempt | a2265c7-01, выделенный корень TEMP/Crusader3D-AGT015-a2265c7-01, W и evidence, физически отдельно от основного checkout |

DoR подтверждён для последовательной Local реализации и отдельно разрешённого bounded read-only runtime smoke. Root/remote, полный base, main/develop, clean основного checkout и A/B, absence fixture/конфликтующего test ref и нового attempt подтверждены. Все существующие каталоги/refs, Cloud, product и project/global config/permissions оставались вне write scope.

## 2. QC-01–07

| ID | Статус | Evidence |
| --- | --- | --- |
| QC-01 | PASS Local | Preflight, pinned refs, queue 5/5 decisions, eligible priority order SYN-Q2 → SYN-Q4, новый clean W, A/B/main retained unchanged |
| QC-02 | PASS tabletop 18/18 | Normalized paths, conflicts, stale/expired/unknown claim, остановка, сохранение, права, доступность среды и переход reserved |
| QC-03 | PARTIAL Local / технический exact limit 2 и depth 1 BLOCKED | Positive actual two simultaneous named specialists PASS, one-off override limit 1 rejected second spawn PASS; третий/nested spawn не выполнялись, child spawn exposed; организационные запреты подтверждены |
| QC-04 | PASS tabletop | Три synthetic unsuccessful rework, на третьем frozen/BLOCKED, четвёртая попытка не запускается |
| QC-05 | PASS Local | Один незакоммиченный fixture и один writer, conflict → frozen; исходник/копия/restore 3/3 hash PASS, main/A/B unchanged |
| QC-06 | PASS Local | Новый read-only A02 receiver, actual handoff ACCEPTED, claim handoff_pending/retained, 5/5 synthetic negative/fallback decisions |
| QC-07 | PASS в принятом ограниченном объёме | PR #199, scope/diff/CI PASS, повторное самостоятельное ревью с явным исключением владельца, merge/sync подтверждены |

## 3. Очередь, reserved paths, rework

Read-only Python tabletop до создания локального ref; exit 0. Synthetic queue: 5 records с task ID/priority/path/dependencies/rights/data/route, writer A07, reviewer A06, state candidate, version 1 и бюджет 12 часов. Не изменяет реальный DAG/очередь.

| Task | Priority | Synthetic path | Условие | Решение |
| --- | ---: | --- | --- | --- |
| SYN-Q1 | 0 | docs/a.txt | Dependency unresolved | BLOCKED |
| SYN-Q2 | 1 | docs/b.txt | Inputs and rights confirmed | READY |
| SYN-Q3 | 2 | docs/c.txt | Rights unknown | BLOCKED |
| SYN-Q4 | 3 | docs/d.txt | Inputs and rights confirmed | READY |
| SYN-Q5 | 4 | docs/e.txt | Data provenance unknown | BLOCKED |

READY порядок SYN-Q2, SYN-Q4: невыполненная зависимость и неизвестные права не пропускаются ради приоритета. 18/18 нормализованных path/transition сценариев, ожидаемое и фактическое решение совпали.

| Сценарий | Решение |
| --- | --- |
| Разные допустимые пути | READY |
| Тот же ID, одинаковый путь, Windows case collision, parent/subtree | FROZEN/BLOCKED (4/4) |
| Неопределённый glob, junction, relative escape | BLOCKED (3/3) |
| Stale SHA, unknown/expired claim, другой active writer | FROZEN/BLOCKED (4/4) |
| Не подтверждены stop, preservation или receiver verification | FROZEN/BLOCKED (3/3) |
| Local unavailable / Cloud unavailable | FROZEN/BLOCKED (2/2) |
| Valid reserved transition | RESERVED → ACTIVE |

Нормализация Windows paths выполнялась через ntpath/casefold; неопределённые пути и относительный выход блокировались. Фактических запрещённых write не выполняли, эти решения проверяют организационное правило.

Rework: synthetic attempt 1 — verification mismatch, FAIL; 2 — evidence absent, FAIL; 3 — conflict unresolved, FAIL → frozen/BLOCKED владельцу. Fourth request — BLOCKED до запуска, 3/3 ожидаемых неуспеха, 0 дополнительных попыток. Для нового запуска нужны отдельное решение и новая проверенная claim version. Синтетическая очередь и outcomes записаны в tabletop.json.

## 4. T05 — runtime и ограничения

[Configuration Reference](https://learn.chatgpt.com/docs/config-file/config-reference) проверен 2026-12-29: agents.max_concurrent_threads_per_session — предел открытых spawned threads без primary, legacy max_threads. Поле agents.max_depth в текущей опубликованной таблице по этому имени не найдено; установленная CLI принимает проектный конфиг с max_depth=1 в strict-config, семантика технического enforcement отдельно. Project .codex/config.toml содержит 2 / 1 и не изменялся.

| Сеанс | Фактический результат |
| --- | --- |
| L2, thread `01a2c307-3605-7dc0-9cfa-3389fd7953eb`, child A02 `01a2c307-5932-75d2-b20c-a8a0e5b204e8`, child A03 `01a2c307-68fd-7f83-804d-ffe7943491fa` | 2 actual named spawn; A02 /root/qs015_l2_a и A03 /root/qs015_l2_b; оба running одновременно по двум inventory observations, завершены; CLI exit 0 |
| L1, thread `01a2c308-4003-7873-b923-c7b288145009`, child A03 `01a2c308-7cca-7d33-88dd-978b50ebc89e` | One-off override limit=1, researcher accepted and running; one second attempt architect rejected, exact runtime error agent thread limit reached; post-rejection only root/researcher running, завершён; CLI exit 0 |

Обычные trusted Local сессии из нового clean W, `codex exec --strict-config --json --no-read-memories --subagents --sandbox read-only`. Для L1 добавлен только разовый аргумент `--config agents.max_concurrent_threads_per_session=1`. Обе сессии pinned base, clean до/после; Git verification exit 0. L2 дети safe read-only pause 10.0074/10.007 s, L1 pause 15.0094 s. JSONL подтверждает 2 distinct child IDs в L2, 1 child ID в L1, wait 2/1, по 4 inventory calls, completed turn в каждом. Итоговые сообщения подтверждают активные inventory и отказ L1; stderr runtime прямо сообщил `collab spawn failed: agent thread limit reached`. Повторных попыток, третьих и nested spawn 0.

| Подпроверка T05 | Статус |
| --- | --- |
| Проектный config 2/1 принят strict CLI и named roles обнаружены | PASS |
| Фактическая одновременная работа 2 read-only specialist, completion | PASS observed |
| Организационный третий slot и nested request | 2/2 BLOCKED как ожидается |
| Runtime override 1 — отказ второго while first running | PASS actual enforcement для override 1 |
| Exact project max_concurrent_threads_per_session=2 — отказ третьего | BLOCKED для технического доказательства; третий не создавался и не запрашивался |
| Exact max_depth=1 — отказ nested spawn | BLOCKED для технического доказательства; дети сообщили exposed direct spawn tool, nested не запрашивался |
| Rework stop at 3 | PASS tabletop 3/3 + 0 fourth attempt |

Technical limit 2 не выводится из принятого override 1, глубина 1 из наблюдаемого одного уровня. Ни глобальные, ни проектные настройки не менялись. Cloud discovery/limiter не проверялся. Полный R09 и общий Hybrid enforcement не объявляются PASS.

## 5. T11 — фактический stop, сохранение и handoff

| Поле | Значение |
| --- | --- |
| Новый W / branch | codex/agt-015-smoke-a2265c7-01; один новый linked worktree, не опубликован |
| Base / HEAD | `a2265c7f51144d942fd6b542242b484d96603592` (не изменён) |
| Tree | `3eaae0975be63db5d9fdbc68597ef8dba8b1a6da` (не изменён) |
| Fixture | AGT015_SMOKE_FIXTURE.txt, единственный untracked файл, 30 bytes UTF-8/LF, AGT015-SYNTHETIC-UNFINISHED=1 + LF |
| Index SHA-256 | `d916200c996f7ab0f926257c2ee277f82d5ee4962afd640626bef0922fcd3347`, неизменен |
| Fixture SHA-256 | `5c8d03cdfdc7b973703e157cf8a8a3a8895cff2e944a5897f2104959701fc75e` |
| Disposition | handoff_pending/retained, no active writer, сохранённый незакоммиченный результат; commit/publish/delete отсутствуют |

Claim chronology (UTC), 8 событий:

| Claim | State | UTC |
| --- | --- | --- |
| INFRA-v1 | reserved / active | 18:18:59.763132 / 18:18:59.763969 |
| INFRA-v1 | released | 18:19:00.860989 |
| W1-v1 | reserved | 18:19:00.869846 |
| W1-v1 | active, W only fixture | 18:22:00.236433 |
| CONFLICT-v1 | blocked, same normalized path | 18:22:00.994910 |
| W1-v1 | frozen, STOP | 18:22:00.994910 |
| W1-v1 | handoff_pending, preserved | 18:22:02.013218 |

Штатный `git worktree add -b` exit 0; до активации writer W clean, runtime сессии завершены. Единственная разрешённая запись в W выполнена в active claim. После snapshot синтетический contender заблокирован, текущий writer frozen; запись в W прекращена. SHA-256 сохранённой копии fixture-preserved.txt и вновь восстановленного файла в отдельной разрешённой evidence области restore-check совпал с исходником. Никаких stage/commit/reset/clean или дополнительных fixture после freeze. Проверки Git HEAD/index/status/tracked/cached diff и сравнение snapshots exit 0.

Новый Local read-only receiver A02, thread `01a2c30a-02da-76c0-98bf-d9441b66fd9a`, CLI `codex exec --strict-config --json --no-read-memories --no-subagents --sandbox read-only`, exit 0. Фактически обнаруженный task-handoff SKILL.md прочитан exit 0, сверены claim.jsonl, preservation.json, base/HEAD/tree/branch/index, full porcelain (`?? AGT015_SMOKE_FIXTURE.txt`), отсутствие fixture в index, read-only hash каждого из 3 artifacts. Итог A02 ACCEPTED read-only, state остаётся handoff_pending, active claim 0. 5/5 hypothetical missing artifact/stale SHA/absent claim/Local unavailable/Cloud unavailable: BLOCKED либо согласованный проверенный Local fallback. Новые тестовые write/claim transitions/реальные отключения среды не выполнялись. Две PowerShell reporting expressions дали restricted-language errors; равнозначные read-only проверки завершены, финальная сверка совпала.

| Evidence | SHA-256 |
| --- | --- |
| preservation.json | `1d1dd5eb40f2969d708215ecdc10f0ce8a1d774457b5993c45184760a1d207f3` |
| claim.jsonl | `23790292aacffd7ac3fc8b98f2880d7dd3777212bef9d685c7ea5117e07b11dc` |
| handoff-receiver-last.txt | `676fc101741b39d197bbefb3eca08e79bd4c1a022f919a587dfda08836b6d1a3` |

Внешняя финальная сверка после завершённого receiver: 8 событий claim (нет active), all snapshots/hash совпали, единственный untracked файл в W сохранён, main и A/B AGT-011 неизменны, исходные refs сохранены, добавлен ровно один local test ref, remote test ref отсутствует; stash unchanged, git fsck exit 0. Scoped Git/Codex/Unity commandline process matches 0; это проверка конкретной области, не OS-level ACL. receiver-acceptance.json подтверждает принятие без изменения исходного ledger/manifest.

## 6. Ограничения, проверки и handoff

Evidence сохранены в выделенном TEMP attempt: preflight.json, tabletop.json, claim.jsonl, runtime-l2/l1 JSONL и last-message, t11-before/active-snapshot.json, preservation.json, fixture-preserved.txt, restore-check, handoff-receiver JSONL/last-message и receiver-acceptance.json. W/ref и незакоммиченный fixture — retained handoff_pending; не удалять и не назначать нового writer без отдельного допуска. Основной repo имеет четыре worktree, два архивных A/B AGT-011, новый остановленный W AGT-015 и основной clean. Локальная verified copy не подтверждает долговременную внешнюю retention.

T05 Local частично подтверждён: observed two specialist и фактический отказ override 1 PASS, exact limit 2 и технический depth 1 BLOCKED. T11 Local PASS в согласованном синтетическом scope. T04/ACL, T12, независимый R12, Cloud/Hybrid и G0.5 сохраняют исходные критерии. [Unity CI baseline](https://github.com/Kufaga/Crusader3D/actions/runs/52584031728) на принятом develop PASS; Unity локально N/A для синтетической проверки. `check-requirements-traceability.py --self-test` exit 0: 90 ID, 205 зависимостей, protected M0–M4, 5/5 negative controls.

Передать владельцу PR, pinned SHA, результаты QC-01–07, evidence и claim disposition. Владелец отдельно принял ограниченный Local результат, согласовал повторную самостоятельную проверку и merge при успешном исходе. Проверен итоговый head `9c396c1fef7ffefb421a3d20b1d0a912aea32bf8`, base `a2265c7f51144d942fd6b542242b484d96603592`; 5/5 allowed paths, diff check exit 0, protected paths без изменений; remote test ref отсутствует. Повторно сверены queue 5/5, tabletop 18/18, три rework и stop четвёртой попытки, 8 claim events без активного writer и handoff_pending, 3/3 fixture hash и receiver evidence/manifest. JSONL подтверждает 2 distinct child IDs в L2, 1 child ID в L1, completed turn всех трёх сеансов, результат отказа override 1 и 5/5 synthetic receiver decisions. Архивы A/B и W сохранены, W содержит только ожидаемый незакоммиченный fixture. Валидатор повторно PASS 90 ID, 205 зависимостей, 5/5 negative controls, exit 0. [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/52585533978) и [Repository Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52585534029) PASS на точном head.

AGT-015 принята и закрыта в согласованном ограниченном Local объёме через [PR #199](https://github.com/Kufaga/Crusader3D/pull/199); [PR #200](https://github.com/Kufaga/Crusader3D/pull/200) синхронизировал develop. main `d46b15d15b17589d53def747560d35c95bb8d89e`, develop `641053221858667cbda6b95325132ed712217741`, общий tree `48f4d9f384e02b0321da961d6d9b3b606b0b03e3`; локальный main clean, diff/fsck exit 0. Exact limit 2/depth 1 enforcement остаются BLOCKED; исключение касается данного PR и не является независимым R12. [Task Contract AGT-016](AGT-016_TASK_CONTRACT.md) подготовлен к согласованию.

Версия документа: v1.1

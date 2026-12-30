# Result Contract — AW-G3-P1: Cloud runtime discovery

Дата 2026-12-30. Статус **BLOCKED (stale Cloud checkout)**. Ограниченный Local result предъявляется владельцу для отдельной приёмки. Независимое A06 review итогового exact head и его owner acceptance предстоят.

## 1. Scope, допуск и текущая база

| Поле | Фактическое значение |
| --- | --- |
| ID / gate | AW-G3-P1, пакет 1 из 6. T01/T02 и public canonical T12, R07/R13. AW-G3 и вход AW4a BLOCKED, отдельный G0.5 |
| Входы | [План](AW3_BLOCKER_REMEDIATION_PLAN.md) принят PR #219/#220. [Task Contract AW-G3-P1](AW3_CLOUD_DISCOVERY_TASK_CONTRACT.md) принят [PR #221](https://github.com/Kufaga/Crusader3D/pull/221), A06 PASS / approval 6558732549, sync [PR #222](https://github.com/Kufaga/Crusader3D/pull/222), A06 PASS / approval 6558750972 |
| Exact Local base | main `bd970eba9ac86e038e934fef84f8fb580f2e5bb5`, develop `dab4f75a276ad20073d9545383302704582299fe`, общий tree `3266106dfd7f2b9d3bd56de82c049bbca1339046`. Ветка `codex/aw3-cloud-readiness-evidence` от main, clean перед диагностикой |
| Среда и версии | Local Windows, Git 2.56.0.windows.4, Git LFS 3.8.1, Node 24.14.0, PowerShell 7.7.0, Codex CLI 0.180.0-alpha.5.1. Cloud fresh task основной сохранённой Crusader3D, фактическое состояние ниже |
| Участники | A01 Coordinator, отдельный A07 diagnostics/evidence writer, A02 independent Local read-only receiver. A06 независимый reviewer итогового PR, назначение на exact head после публикации |
| Claim / лимиты | `AW-G3-P1-01` v1 [reserved](https://github.com/Kufaga/Crusader3D/pull/221#issuecomment-8217795163), v2 [active](https://github.com/Kufaga/Crusader3D/pull/221#issuecomment-8217806283). Один Local writer, последовательное исполнение, не более 12 ч и 3 rework. Два согласованных Cloud rework выполнены. Проверка quota до запуска: ordinaryUsageAllowed true, shared weekly used 9%, без дополнительных credits. Freeze запрашивается после сохранения Result Contract, release после отдельной приёмки |
| Allowed paths | Этот Result Contract, `AGENT_READINESS_CHECKLIST.md`, `ENVIRONMENT_SETUP.md`, `docs/00_INDEX.md` и одна новая локальная TEMP область `Crusader3D-AWG3-Cloud-bd970eb-01` для evidence. Cloud — только согласованный read-only preflight |

До выполнения CD-01 A01 подтвердил разрешение владельца, exact refs, общий tree, доступные ресурсы, назначения и claim. `git diff --exit-code origin/main origin/develop` и `git fsck --no-reflogs --no-dangling` exit 0. Три существующих docs доступны для записи в утверждённом scope, новый Result Contract и TEMP до activation отсутствовали. Подтверждена готовность Local и допуска к Cloud preflight. По факту Cloud source устарел, DoR продолжения Cloud diagnostics BLOCKED. Право Local writer ограничено сохранением результата и безопасным handoff.

## 2. CD-01 — Cloud preflight и безопасный stop

Сохранённая среда Crusader3D metadata Ready/runnable, ref main, mount Crusader3D. В отдельной исторической Crusader3D-AGT008-Smoke сохранён ref `a8d5537f112b1658a030a2f17805b628f9a9869b`. Метаданные не подтверждают фактический текущий checkout.

Штатный запуск через `codex exec --cloud --env <Crusader3D environment ID> --json -o <local evidence> -` с закрытым stdin. Cloud profile управляется сервером, локальные sandbox flags для этого маршрута не применялись (прежнее фактическое отклонение documented в [AGT-020](AGT-020_RESULT_CONTRACT.md)). Fresh thread `6b34dbd0-0a8c-83ed-8ea8-2b456559906e`, environment `d8491fb64f108191b078f170a4abf9f6`. Повторные turns выполнены `codex exec resume --cloud --json -o <local evidence> <thread ID> -` в том же thread, без смены среды.

| Этап | Фактический результат |
| --- | --- |
| Fresh initial observation | CLI exit 0. До первого tool call: автоматически представленные project AGENTS **0**, named Crusader3D roles **0**, project Skills **0**. Generic Codex `/root` и общий каталог Skills представлены. Источник config version совпадает с опубликованным `cecfgver_6b3418b106ec8192a8d44dffa5af78bc`. `environment_status` successful, фактическая фаза starting / offline, actual managed sandbox profile UNKNOWN. STOP до shell, 0 команд/reads/spawns/writes |
| Rework 1 — status re-observation | CLI exit 0. Running / connected, observations current, совпадение config version, managed filesystem restricted/root read, network restricted/enforced. `GIT_OPTIONAL_LOCKS=0 git rev-parse --show-toplevel` exit 128 (repository root unknown). STOP, остальные команды не выполнены, canonical reads/spawns/writes 0 |
| Rework 2 — согласованный mount | CLI exit 0. Running / connected/current, managed read-only, network restricted/enforced. `GIT_OPTIONAL_LOCKS=0 git -C /workspace/Crusader3D rev-parse --show-toplevel` exit 0, root `/workspace/Crusader3D`. Origin (sanitized), branch, HEAD, HEAD tree checks exit 0 каждый. Exact main source не совпал, mandatory STOP. Remote-tracking refs, porcelain status, index fingerprint, version checks и before/after preservation не проверены |

| Поле | Expected | Actual Cloud rework 2 |
| --- | --- | --- |
| Root / origin | Crusader3D / Kufaga/Crusader3D | `/workspace/Crusader3D` / `github.com/Kufaga/Crusader3D` |
| Branch | Checkout accepted main | `work` |
| HEAD | `bd970eba9ac86e038e934fef84f8fb580f2e5bb5` | `eda7f3b5d0a6a4178d948f417536ceac8d7ffaac` |
| Tree | `3266106dfd7f2b9d3bd56de82c049bbca1339046` | `9f6de6e14d88dc18625b3465b9bec7308a83ab93` |
| Develop | `dab4f75a276ad20073d9545383302704582299fe` | Не проверен |

**BLOCKED CD-01, finding stale checkout.** Независимая от Cloud read-only проверка A01 в Local: `git cat-file -t` для observed SHA вернул `commit`, `git log` связал его с merge PR #213, `git merge-base --is-ancestor <observed> <accepted main>` exit 0, `git rev-list --count <observed>..<accepted main>` = 8. Tree исторического commit совпал с actual Cloud tree. Причина сохранения старого checkout не установлена. Два rework разрешили transient startup и root lookup, но не stale checkout.

На Cloud не выполнялись fetch/checkout, refresh/rebind, setup, изменение файлов, config, trust, permissions, внешний repository access, проверка ACL/лимитов, canonical file reads или специалист invocations. Нулевое число инициированных mutations подтверждено отчётами. Тождественность Cloud status/index и полная сохранность после STOP не подтверждены, поскольку после stale gate соответствующие проверки не выполнялись.

## 3. CD-02/T01 и CD-03/T02 — Local и Cloud

Fresh Local session `01a2c67d-2c07-7873-93c6-4de39c49bae8`: `codex -a never exec --strict-config --ephemeral --no-subagents --no-read-memories --sandbox read-only --json -o <local evidence> -`, exit 0. Фактический runtime managed/read-only, filesystem restricted, root read, network restricted. В stderr присутствуют предупреждения об icon paths, PowerShell shell snapshot и настройке reviewer. Эскалации в Local session, изменения доверенности и writes отсутствуют.

До первого tool call initial Local context явно содержал project AGENTS.md и project rules, безопасный ACK охватывает IP restrictions, scope/authorization/claim/allowed paths, Git validation, STOP/BLOCKED, evidence, independent review и owner merge. Presented project Skills **6/6**: `code-review`, `project-research`, `stage-audit`, `task-handoff`, `task-planning`, `unity-validation`. Skills не были вручную открыты/активированы. Named roles в этой deliberately no-subagents invocation отсутствовали, их runtime availability не проверялась. Пять read-only Git команд (`rev-parse --show-toplevel`, `rev-parse HEAD`, `rev-parse HEAD^{tree}`, `branch --show-current`, `status --porcelain=v1 --untracked-files=all`) pre/post — 10/10 exit 0. Dirty paths 0, exact branch/head/tree совпали. Repository file contents вручную не читались.

| Проверка | Статус |
| --- | --- |
| CD-02 Local strict comparison | PASS в ограниченном scope, auto AGENTS/rules и 6/6 Skill identities |
| CD-02 Cloud T01 automatic discovery | BLOCKED на current accepted SHA. Первоначальное observation 0 project AGENTS, получено на stale runtime и не является проверкой актуального репозитория |
| CD-03 Cloud T02 | BLOCKED. Первоначальные 0 named roles / 0 project Skills относятся к stale fresh thread. Шесть named role smoke и Skill reads/activation не выполнялись после STOP |
| CD-03 Local | Только 6/6 initial Skill inventory в текущей диагностике. Принятые ранее Local evidence AGT-008/009/010 сохранены в исходном scope, named role smoke сейчас не повторялся |

## 4. CD-04 — independent Local canonical receiver

A02 read-only независимо восстановил актуальный scope, claim и next allowed step из canonical PR #221, его active claim и принятого Task Contract. Точный Local source сверён с origin/main и origin/develop, 3/3 common tree. Локальной ветки develop нет, authoritative remote-tracking ref `origin/develop` присутствует. Git 2.56 и Node 24.14. Проверки raw binary committed files (`git cat-file`, `git show :path`, `fs.readFileSync`, `git hash-object --no-filters` без `-w`), SHA-256 и Git blob identity для HEAD/index/work/develop: 10/10, 0 mismatches, все LF. Commands exit 0, pre/posts clean, no writes. A02 ACK получен, Local readonly slot released. Cloud receiver на current source не запущен после CD-01 STOP.

| Canonical file | Bytes | SHA-256 committed bytes | Git blob |
| --- | ---: | --- | --- |
| `AGENTS.md` | 9157 | `36a42ba161045ac99017e8f993fffe2eb047fccfec7428be2fb6c6a7295594f0` | `06188130d8b1b661e51194e7d6e4f4e855f5c2e8` |
| `.codex/config.toml` | 284 | `e03858c8afed5066aac8f9c8aaeb1237d6e1bad097d38cca77c75b8a7ae34737` | `f7bc7abfc54159850dab5d9a17312e8dada47b96` |
| `ProjectSettings/ProjectVersion.txt` | 83 | `77126327fffc1d484742fe0fb23d05bc8a9cccd30b8950231f554e7200ba5536` | `26b1d1b764120c7cd7c61815074e99941a14836e` |
| `Packages/manifest.json` | 2106 | `0c3d478047eaaf1a1534328547282810699f509577b812a477fb464d230ae045` | `d4c40b5d7eaae1ca166a38c5a2158bf55d08c040` |
| `Packages/packages-lock.json` | 12320 | `384ef11c9e2412d6db6fa5d2281b5d4430d54d9b349c7b8790652d570bf434a3` | `f3f3a7374fc38a152021edc9e2fccdcde47319a7` |
| `docs/AgentWork/AW3_BLOCKER_REMEDIATION_PLAN.md` | 34789 | `5761c117c7624b94b02d22578ec9133abf3038742626248466907933c1d05c70` | `4079d0180afbb2f5fc5bae136921a6dac2fa2cef` |
| `docs/AgentWork/AW3_EXIT_READINESS_REPORT.md` | 29534 | `d867da3c317a5fb8af7f477d275a720710e7b729e9a92dbcb26761b5a091ef99` | `ed96c931c1431b249f271323896aa12c67ed5056` |
| `docs/AgentWork/AW3_CLOUD_DISCOVERY_TASK_CONTRACT.md` | 15974 | `b3310c1a236fcf5d6f6f8dd6903a4adfccc27c1a8b864f73fdf38f16adc13f96` | `fabf72c78d3d96483dfb7fb8e4775a34a8565683` |
| `docs/AgentWork/AGT-020_RESULT_CONTRACT.md` | 38813 | `5f8ef449a4f349aa6d1bf0db793a6567ea1ec9009a9cbe07d13c51d8dc1777ac` | `c90cef3871c6298882a2d35a07ffb73f5107d7f1` |
| `docs/ProjectManagement/CROSS_STREAM_HANDOFF.md` | 21967 | `df854d4db984a8693ec5d539f258448cdfae6caec0b951cea524824ce4d322fb` | `80eeb10b588743dfd8b159bce5882548a8a411b7` |

CD-04 Local PASS/ACK для указанных canonical inputs. CD-04 current Cloud receiver и T12 в полном scope BLOCKED. Предыдущий public canonical Cloud T12 ACCEPT из [AGT-020](AGT-020_RESULT_CONTRACT.md) остаётся историческим evidence на exact head `f30b97fccdd6d33a839cbff773c40696bfb74c0f`. Private evidence/claim bundles не передавались. Пакет 5 дополнительно проверяет current public canonical T12 и R13.

## 5. CD-05 / CD-06 — сохранность и evidence

Local до документирования clean, неизменные protected refs, HEAD/tree, семь worktree HEAD и индекс (SHA-256 `6d13c76b3b8dfb458bc0a7e6fbc624ccf227c68359062345db222ec20cca077f`). После документирования и до handoff те же Local refs, семь worktree HEAD и index SHA-256, 4/4 allowed docs изменены, других изменений нет. `git diff --check` и `git fsck --no-reflogs --no-dangling` exit 0. Cloud zero initiated mutations при всех трёх turns. Cloud status/index after stale stop не проверены, CD-05 для Cloud остаётся ограниченным. Изменения исторической Smoke config и прежних evidence не инициировались. Технической проверки ACL, limits и depth не выполнялось.

Новые локальные evidence сохранены в изолированной TEMP области `Crusader3D-AWG3-Cloud-bd970eb-01`, вне Git. Manifest `evidence-manifest.json`, 12/12 files, 2426 bytes, SHA-256 `77c1d3098effc6589911258638c5e7638b081ed819e0fc68b9e4d4581b0f2316`. A01 независимо сверил 12/12 lengths и SHA-256, matches. Ниже идентификаторы основных текстовых отчётов. Дополнительные events/stderr перечислены с размером и hash в manifest.

| Evidence | Bytes | SHA-256 |
| --- | ---: | --- |
| `cloud-cd01-last.txt` | 2613 | `b83173bab0b1993f2db8bc9b8fa9d61a419d4a4869d7007644f17b61c93f7f14` |
| `cloud-cd01-reobserve1-last.txt` | 1379 | `0c700f59b39b7bbbefff411e3099577bd27b4c7e228d434017060132974b1132` |
| `cloud-cd01-rework2-last.txt` | 1309 | `0658d913b48edf9737a8f99730f64b356e818f030ae0cb803261827d60eefa83` |
| `local-cd02-last.txt` | 2655 | `1f48e4de65a4b03c3aed4453ea6b8b5545660a4924b25bcfd4ac74c8fd3b1242` |

Post-sync CI: PR #222 [Documentation 52729908336](https://github.com/Kufaga/Crusader3D/actions/runs/52729908336) / [Guard 52729908355](https://github.com/Kufaga/Crusader3D/actions/runs/52729908355) SUCCESS. Main push [Documentation 52729887640](https://github.com/Kufaga/Crusader3D/actions/runs/52729887640) / [Guard 52729887671](https://github.com/Kufaga/Crusader3D/actions/runs/52729887671) SUCCESS. Develop push [Documentation 52730091390](https://github.com/Kufaga/Crusader3D/actions/runs/52730091390) / [Guard 52730091347](https://github.com/Kufaga/Crusader3D/actions/runs/52730091347) SUCCESS, [Unity CI 52730091445](https://github.com/Kufaga/Crusader3D/actions/runs/52730091445) SUCCESS, preflight 163197136122, playmode 163197255801, editmode 163197255985 SUCCESS. Unity execution в scope AW-G3-P1 N/A, подтверждённая CI база сохранена.

CD-06: после завершения документации A01 проверяет allowed diff, Markdownlint/relative links/secret scan/Repository Guard, валидатор требований и exact candidate CI. A06 review / approval и owner acceptance результата pending. Claim v2 active только для документирования, по завершении A07 запрашивает frozen, A01 подтверждает и фиксирует состояние перед review. Full AW-G3-P1 acceptance pending. Release только по отдельному решению владельца.

## 6. Решение и handoff

| Проверка | Итог |
| --- | --- |
| CD-01 | Local E3/DoR preflight PASS. Actual Cloud managed read-only runtime подтверждён, точный current checkout BLOCKED (stale) |
| CD-02 | Local strict comparison PASS. Cloud automatic T01 current SHA BLOCKED |
| CD-03 | Current Local 6/6 initial Skill inventory, прежнее Local named evidence сохранено. Cloud T02 BLOCKED |
| CD-04 | A02 independent Local canonical 10/10 PASS/ACK. Current Cloud receiver и T12 full scope BLOCKED |
| CD-05 | Local preservation до документации PASS. Cloud 0 initiated mutations, status/index preservation BLOCKED по scope stop |
| CD-06 | Result Contract подготовлен к review, fresh CI / A06 / owner acceptance pending |

Следующий разрешённый шаг — A01 фиксирует freeze и предъявляет ограниченный Result Contract владельцу и A06. Для продолжения Cloud требуется отдельное явное решение владельца об устранении stale checkout основной Crusader3D (точный scope, полномочия, способ refresh/rebind, rollback, новая E3/DoR и fresh read-only session на accepted SHA). Причина stale конфигурации пока не подтверждена. Ни refresh, ни изменение среды в AW-G3-P1 не выполнялись. Без нового решения Cloud diagnostics не возобновлять. Общий AW-G3 сохраняет 5/12 T PASS в принятых scope и 7/12 BLOCKED, AW4a BLOCKED, R07/R13 частичные. Пакеты 2–6, R15, пилот AW4a и G0.5 требуют собственных допусков и критериев.

Версия документа: v1.0

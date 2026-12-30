# Result Contract — AW-G3-P1: Cloud runtime discovery

Дата 2026-12-30. Статус **ACCEPTED в ограниченном объёме PR #224/#226, полный AW-G3-P1 BLOCKED (автоматическое Cloud discovery и named smoke)**. Stale checkout устранён отдельно согласованным Refresh, re-pin довёл Cloud до main `a81124cd25f7dd503911e8e5b645376c1a9d9012`. Current main CD-01 подтверждён и после rollback экспериментального Start skill. Public canonical CD-04 подтверждён на той же Git базе, в предыдущем published snapshot, полный T12/R13 отдельны. Local CD-04 повторно подтверждён на актуальной базе, Local CD-02 strict PASS на предшествующем pin с идентичными canonical inputs. Native CLI/launcher и environment-local Start skill experiment не дали подтверждённого project discovery, безопасный rollback завершён. Ограниченный результат принят владельцем после независимого A06 exact-head PASS. Ниже сохранены исторические evidence и этапы подготовки. Разделы 1–11 сохраняют первоначальный проход, Refresh и re-pin, раздел 12 — последующую диагностику native discovery, Start skill и rollback.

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

## 6. Историческое решение и handoff до Refresh

| Проверка | Итог |
| --- | --- |
| CD-01 | Local E3/DoR preflight PASS. Actual Cloud managed read-only runtime подтверждён, точный current checkout BLOCKED (stale) |
| CD-02 | Local strict comparison PASS. Cloud automatic T01 current SHA BLOCKED |
| CD-03 | Current Local 6/6 initial Skill inventory, прежнее Local named evidence сохранено. Cloud T02 BLOCKED |
| CD-04 | A02 independent Local canonical 10/10 PASS/ACK. Current Cloud receiver и T12 full scope BLOCKED |
| CD-05 | Local preservation до документации PASS. Cloud 0 initiated mutations, status/index preservation BLOCKED по scope stop |
| CD-06 | Result Contract подготовлен к review, fresh CI / A06 / owner acceptance pending |

Следующий разрешённый шаг — A01 фиксирует freeze и предъявляет ограниченный Result Contract владельцу и A06. Для продолжения Cloud требуется отдельное явное решение владельца об устранении stale checkout основной Crusader3D (точный scope, полномочия, способ refresh/rebind, rollback, новая E3/DoR и fresh read-only session на accepted SHA). Причина stale конфигурации пока не подтверждена. Ни refresh, ни изменение среды в AW-G3-P1 не выполнялись. Без нового решения Cloud diagnostics не возобновлять. Общий AW-G3 сохраняет 5/12 T PASS в принятых scope и 7/12 BLOCKED, AW4a BLOCKED, R07/R13 частичные. Пакеты 2–6, R15, пилот AW4a и G0.5 требуют собственных допусков и критериев.

## 7. Согласованный Refresh и повторный DoR

После первоначального STOP владелец отдельно разрешил Refresh основной Cloud-среды Crusader3D, повтор CD-01–04 и обновление [PR #224](https://github.com/Kufaga/Crusader3D/pull/224). Изменение выполнено A01 в штатном setup, отдельный setup writer остановлен до назначения A07. A07 выполняет только read-only повторные diagnostics на fresh published source и документирование в тех же четырёх allowed paths.

| Поле | Фактическое значение |
| --- | --- |
| Accepted main / develop | `bd970eba9ac86e038e934fef84f8fb580f2e5bb5` / `dab4f75a276ad20073d9545383302704582299fe`, общий tree `3266106dfd7f2b9d3bd56de82c049bbca1339046` без drift |
| Result candidate до повторных diagnostics | `bee94cadf7ca075a7f68a5581b5c14d13742139a`, ветка `codex/aw3-cloud-readiness-evidence`, clean |
| Setup session / published version | `6b3417d3-3e48-83eb-bc5d-af75c6f6107c`, прежняя `cecfgver_6b3418b106ec8192a8d44dffa5af78bc`, новая `cecfgver_6b34df64627881928d40badbfa7f2e37` |
| Actual setup refresh | Clean fast-forward `d5cc6bbfce8d18a3a99625964237ca20e8bc1a76` → `bd970eba9ac86e038e934fef84f8fb580f2e5bb5`, common tree `3266106dfd7f2b9d3bd56de82c049bbca1339046`, remote main/develop verified. Начальный HTTP 503 восстановлен штатной повторной попыткой. 16 изменённых файлов только docs, 5/5 canonical inputs unchanged |
| Setup integrity | Setup draft revision 1 / runtime spec revision 4 unchanged. Clean pre/post, index SHA-256 `e63b517b9f97ac076cc2c5a44dfab494514f13c8b394c1a3395441c0edc3bef5` → `f8ff01388f67818779378f35b79ad125ee1d0e4fde40e31edbc028917366e1f4` в рамках штатного FF. A01 подтвердил Save for future chats, UI Published и metadata Ready/runnable. Original AGT008-Smoke сохранена |
| Claim / лимиты | `AW-G3-P1-01` v5 [active](https://github.com/Kufaga/Crusader3D/pull/224#issuecomment-8218231889), одна новая TEMP область `Crusader3D-AWG3-Cloud-bd970eb-02`, прежняя 01 retained. A07 sole writer docs/evidence, A02 independently read-only repeated Local receiver 10/10 ACK без drift и освободил slot. Normal usage 11%, cap 12h и до 3 rework в согласованном Refresh scope. Две fresh Cloud сессии последовательно, одна startup re-observation того же CD-01–03 thread |

E3 PASS: предшествующий candidate clean, `git diff --exit-code origin/main origin/develop` и `git fsck --no-reflogs --no-dangling` exit 0. Повторный запуск fresh Cloud разрешён после owner approval, нового опубликованного source и актуального claim. До подтверждения фактического running/connected и read-only profile shell/repository reads заблокированы.

## 8. Повтор CD-01–03 — current Cloud runtime и Local strict

Fresh Cloud thread `6b34dffb-4d94-83ed-b512-241f235f107e`, штатный `codex exec --cloud --env <Crusader3D environment ID> --json -o <local evidence> -`, CLI exit 0. До первого tool call project AGENTS **0**, named project roles **0**, project Skills **0**, project rules ACK unavailable. Две `environment_status` observations success подтвердили новую source/latest config version equality, фазу starting/offline, actual profile unverified. STOP до shell. В том же thread выполнена согласованная startup re-observation через `codex exec resume --cloud --json -o <local evidence> <thread ID> -`, CLI exit 0.

| CD-01 поле | Фактический результат |
| --- | --- |
| Environment / profile | Cloud `fdc0e35a2524819192c74e5986f4a473`, running/connected/current, managed filesystem restricted, special root read, network restricted/enforced |
| Published source | Source/latest `cecfgver_6b34df64627881928d40badbfa7f2e37` identical, PASS |
| Repo / branch | `/workspace/Crusader3D`, sanitized origin `github.com/Kufaga/Crusader3D`, branch `work` с exact accepted main content |
| HEAD / origin/main | `bd970eba9ac86e038e934fef84f8fb580f2e5bb5`, tree `3266106dfd7f2b9d3bd56de82c049bbca1339046`, exact match, stale resolved |
| Develop | Cloud local `develop` и `origin/develop` отсутствуют, `rev-parse` ref/tree checks exit 128. Accepted develop/common tree independently confirmed в setup и Local. Cloud fetch не выполнялся |
| Status / index | Staged / unstaged / untracked 0/0/0. Index pre/post SHA-256 `e02fe1bd71539b48dc6ff9d86659dfdd1cf8565f51ea7fd8087fe64f96cbbb78` identical, HEAD/tree/status preserved |
| Versions | Git 2.56.1, Git LFS 3.6.1, Node 24.22.3, Codex CLI 0.172.0-alpha.2 |

Git commands `GIT_OPTIONAL_LOCKS=0 GIT_NO_LAZY_FETCH=1 git -C /workspace/Crusader3D`: `rev-parse --show-toplevel`, `symbolic-ref --short HEAD`, `rev-parse HEAD`, `rev-parse HEAD^{tree}`, `rev-parse --verify refs/remotes/origin/main`, `config --get remote.origin.url`, `rev-parse --git-path index`, `status --porcelain=v1 -z --untracked-files=all` с отключёнными fsmonitor/untrackedCache, `ls-tree -r --name-only HEAD -- .codex/agents .agents/skills` — exit 0 каждый. Develop checks exit 128 как описано выше. 14 `show HEAD:<permitted-file>` reads и четыре version checks exit 0. Read-only pre/post integrity PASS для exact current main. **CD-01 stale finding resolved**. Отсутствие develop refs в Cloud фиксируется как ограничение прямого Cloud сравнения веток.

| CD-02/03 | Initial automatic inventory | Committed files manual availability / smoke |
| --- | ---: | --- |
| AGENTS.md / config | 0 project AGENTS, config discovery unknown | 1/1 AGENTS + 1/1 config read, bounded manual rule ACK |
| Named role definitions | 0 presented | 6/6 manual file reads: A02 `architect`, A03 `researcher`, A04 `developer`, A05 `qa_engineer`, A06 `reviewer`, A07 `devops` |
| Project Skills | 0 presented | 6/6 manual file reads: `code-review`, `project-research`, `stage-audit`, `task-handoff`, `task-planning`, `unity-validation` |
| Actual runtime | Named read-only invocation route not offered in observed session | 0 named specialist invocations, 0 Skill activations. Supported strict-config/automatic-discovery mechanism not presented. No nested CLI or generic surrogate |

Manual AGENTS ACK охватил scope, pinned SHA, actual technical permissions, owner authorization, exclusive writer claim, evidence, provenance, STOP/BLOCKED. `.codex/config.toml` содержит `max_concurrent_threads_per_session = 2`, `max_depth = 1`, их runtime recognition/enforcement здесь не подтверждались. Manual file availability **14/14 PASS**, однако observed initial automatic discovery **FAIL** (0/0/0), current Cloud T01/T02 **BLOCKED** для полного критерия. Отдельная fresh CD-04 сессия также не обнаружила project initial instructions/roles/Skills. Ни named role smoke, ни Skill activation не имитировались.

Repeat Local CD-02: временный штатный switch на существующую clean main, fresh CLI `codex -a never exec --strict-config --ephemeral --no-subagents --no-read-memories --sandbox read-only --json -o <local evidence> -`, thread `01a2c691-25dd-7051-befb-edb8ef0ee8cf`, exit 0. Initial project AGENTS/rules present, 6/6 project Skill identities auto-presented, deliberate no-subagents, read-only managed. Root/HEAD/tree/branch main/status clean pre/post, 10/10 command checks exit 0. Local main index SHA-256 `5ef231a8325822eb9988fdf65a311b6b5aa49feddbebd57b75f86ebd3844d3ea` unchanged pre/post session. Return switch на исходный clean candidate `bee94cadf7ca075a7f68a5581b5c14d13742139a` выполнен штатно, без изменения refs. Candidate index raw fingerprint (`e1e17a75a2ce47ae79f7804659ed6b5d48c987d50376ebd056e4f68d0b6dec92` → `1d5c46ee7a1a55240a91b2c0abc6eb69d33671fee376dbfea2cd62e885d3e601`) изменился в рамках двух authorized switches, logical index/working tree exact candidate, `git diff --cached --exit-code HEAD` и `git diff --exit-code HEAD` exit 0, семь worktree HEAD и protected refs сохранены. **Local strict comparison PASS**, новых named role smoke или Skill activation в этой deliberately no-subagents invocation нет.

## 9. Повтор CD-04 — independent current public canonical receiver

Standalone fresh Cloud receiver thread `6b34e0c4-83a8-83ed-8fe9-603f8bd09069`, штатный CLI exit 0. Два `environment_status` observations starting/offline → running/connected/current, managed restricted/root read, network restricted/enforced, новая published source version equality. Receiver самостоятельно подтвердил root, origin, exact HEAD/origin/main `bd970eba9ac86e038e934fef84f8fb580f2e5bb5`, HEAD/origin-main tree `3266106dfd7f2b9d3bd56de82c049bbca1339046`, clean 0 и pre/post index SHA-256 `e02fe1bd71539b48dc6ff9d86659dfdd1cf8565f51ea7fd8087fe64f96cbbb78` identical. `show-ref --verify --quiet refs/heads/develop` и `refs/remotes/origin/develop` exit 1 (absent), fetch не выполнялся.

Receiver не получал ожидаемые file digests. Python 3 `-B` in-memory raw byte checks (три процесса exit 0), `git cat-file blob HEAD:<path>`, `git cat-file blob :<path>`, `git rev-parse HEAD:<path>` и `:<path>`, `git ls-files --stage -- <path>` — 10/10 exit 0. `Path.read_bytes()`, SHA-256 и собственное вычисление Git blob SHA-1 по Git header плюс raw bytes — 10/10 HEAD/index/working equivalence, 10/10 stage-0 identity, ноль mismatches. Фактические byte counts, SHA-256 и blob IDs для всех 10 canonical files совпали с таблицей раздела 4. A07 дополнительно разобрал 10 уникальных Cloud rows (raw actual output) и независимо сравнил counts, hashes и blob IDs с Local `origin/main` raw committed bytes, 10/10 PASS, 0 mismatches, Node command exit 0. A02 independent Local repeat 10/10 PASS/ACK на том же accepted source без drift.

Receiver ACK: verified committed Task Contract scope, AW-G3-P1, CD-04 public current canonical verification read-only. Claim ID из committed contract совпадает с supplied public assignment metadata `AW-G3-P1-01` active v5, current claim status не запрашивался у внешнего GitHub. Next allowed step — bounded ACK to A01, Local CD-06 Result Contract, independent A06 and separate owner acceptance. Private evidence, внешний network/repository access, writes или agent invocation отсутствовали. **CD-04 current Local и Cloud public canonical receiver PASS/ACK на exact accepted SHA**, полный T12/R13 остаётся частичным, дальнейший пакет 5 проверяет следующий current SHA отдельно.

## 10. Повторная сохранность, evidence и актуальное решение

Новые локальные evidence в `Crusader3D-AWG3-Cloud-bd970eb-02`, вне Git. Manifest `evidence-manifest.json`, 12 files, 2619 bytes, SHA-256 `d27ad3bbdd6e7fa78e7c2001313f8c3d1bbcec9ab84aa3b33f11cb169576d0ef`. A01 independently verified 12/12 file lengths/SHA-256. Предыдущая область 01 сохранена, manifest hash unchanged `77c1d3098effc6589911258638c5e7638b081ed819e0fc68b9e4d4581b0f2316`.

| Evidence | Bytes | SHA-256 |
| --- | ---: | --- |
| `cloud-cd01-03-last.txt` | 2684 | `23c24ebbdaaabfc79d953428467fe0a6ad09707be19d8371fdaccf910a66db75` |
| `cloud-cd01-03-reobserve1-last.txt` | 4369 | `c1ea64027fe85b739ce9f1cb8aa67c522c1684de2043e8ef4ca8a063cf24c231` |
| `cloud-cd04-last.txt` | 7256 | `47118d221a11f0d9bab2d13fa6ac4a1716e289ce932529bf61adccf05928dd2e` |
| `local-cd02-last.txt` | 1169 | `d2d92b5827c2e6e3cae1d8029f2f9757a779799a44277fc55f06fa78ff314fd9` |

CD-05 current read-only diagnostics: both fresh Cloud threads exact HEAD/tree/status/index before/after preserved, zero initiated mutations in read-only tasks. Local clean candidate retest completed, 4 allowed docs only for result update, original evidence 01 retained. Setup FF/index change/publish отдельно согласованы и описаны в разделе 7. ACL, permission probes, limit/depth enforcement, other configs, original Smoke, GitHub rules/permissions и product contents не менялись в repeat diagnostics. CD-06 updated candidate validation, CI, independent A06 review exact head и owner acceptance pending. Writer запрашивает freeze после сохранения result, release только по решению владельца.

| Проверка | Актуальный итог |
| --- | --- |
| CD-01 | PASS в scope current Cloud main source and read-only setup/runtime. Stale checkout resolved. Cloud develop refs absent, Local/setup accepted common tree confirmed independently |
| CD-02 | Repeat Local strict PASS. Manual Cloud AGENTS/config ACK и availability PASS. Automatic project instructions observed absent (FAIL), full Cloud T01 BLOCKED |
| CD-03 | Current Cloud six committed role files + six Skill files manually 12/12 PASS, 0/0 initial role/Skill discovery, 0 named smoke/0 Skill activation. Full Cloud T02 BLOCKED. Local initial 6/6 project Skills PASS, ранее принятые Local named evidence retained |
| CD-04 | Current independent Local и Cloud public canonical 10/10 PASS/ACK, zero mismatches, exact source preserved. Full T12/R13 separate |
| CD-05 | Current Local/Cloud read-only diagnostics preservation PASS в выполненном scope. Historical stale stop limitation retained in section 2 |
| CD-06 | Updated PR #224 предъявляется повторно, candidate checks/independent review/owner acceptance pending |

**AW-G3-P1 remains BLOCKED** из-за automatic Cloud discovery и отсутствия поддерживаемого named-role/Skill activation route в наблюдавшихся fresh sessions. Stale checkout remediated, public canonical receiver подтверждён на `bd970eba…`. До завершения документации обнаружен новый upstream pin, выполнен STOP зависимых записей и сохранён уникальный Result Contract. Актуальный повтор приведён ниже.

## 11. Re-pin после upstream PR #223 и финальный current Cloud result

В ходе работ приняты изменения [PR #223](https://github.com/Kufaga/Crusader3D/pull/223) в другом потоке и выполнен sync develop. A01 остановил зависимые записи AW-G3-P1, проверил diff upstream: изменены только `docs/PROJECT_PROBLEMS.md` и `docs/ProjectManagement/PROBLEM_TRACEABILITY_MATRIX.md`, все 10 canonical inputs, `.codex` и `.agents` без изменений (diff exit 0). Штатный merge accepted baseline в feature без force сохранил единственную unstaged правку Result Contract. Владелец ранее согласовал Refresh, повтор CD-01–04 и обновление PR #224. A01 повторно установил exact source, выполнил дополнительный scoped setup FF/publish, проверил актуальный claim и передал диагностику A07.

| Поле | Актуальное значение |
| --- | --- |
| Accepted main / develop | `a81124cd25f7dd503911e8e5b645376c1a9d9012` / `ea81f0d1bbc435683b31c14788c89745f9ad095d`, общий tree `919d970242e25021c2dce369f538e66af4827f34`. `git ls-remote` подтвердил exact remote refs до итоговой записи |
| Local feature before result | `d164fa6e805eaefe1cea800b56ac970037887a0f`, `codex/aw3-cloud-readiness-evidence`, единственная unstaged правка Result Contract, no staged changes, `git diff --cached --exit-code HEAD` / `git diff --check` / `git fsck --no-reflogs --no-dangling` exit 0 |
| Second setup refresh | Clean fast-forward `bd970eba9ac86e038e934fef84f8fb580f2e5bb5` → `a81124cd25f7dd503911e8e5b645376c1a9d9012`, 2 docs, 73 insertions / 67 deletions. 5/5 setup canonical inputs identical, config unchanged. A01 Save for future chats / UI Published, both metadata Ready/runnable, original Smoke unchanged. Prior publication `cecfgver_6b34df64627881928d40badbfa7f2e37` retained |
| New Cloud publication | `cecfgver_6b34e2a2101081928784d9609e4fb976`, actual current source/latest version equality подтверждена в fresh receiver |
| Claim | `AW-G3-P1-01` v6 [active](https://github.com/Kufaga/Crusader3D/pull/224#issuecomment-8218565697), новый evidence scope `Crusader3D-AWG3-Cloud-a81124c-01`, предыдущие 01/02 retained. Один A07 writer только 4 docs/evidence, A02 independent Local re-pin 10/10 ACK без drift, slot released |
| Base CI | Main push [Documentation 52733055333](https://github.com/Kufaga/Crusader3D/actions/runs/52733055333) / [Guard 52733055346](https://github.com/Kufaga/Crusader3D/actions/runs/52733055346) SUCCESS. Develop push [Documentation 52733423813](https://github.com/Kufaga/Crusader3D/actions/runs/52733423813) / [Guard 52733423870](https://github.com/Kufaga/Crusader3D/actions/runs/52733423870) / [Unity 52733423916](https://github.com/Kufaga/Crusader3D/actions/runs/52733423916) SUCCESS. Unity execution в scope P1 N/A |

**Fresh independent combined CD-01–04 receiver.** Cloud thread `6b34e329-c3e4-83ed-82eb-8ac8a97c7061`, штатный `codex exec --cloud --env <Crusader3D environment ID> --json -o <local evidence> -`, CLI exit 0. До первого tool call project AGENTS/instructions absent, named roles 0, project Skills 0, automatic project ACK absent. Первая environment observation starting/offline, одна bounded re-observation running/connected/current, verified managed restricted filesystem, special root read, read-only sandbox, restricted/enforced network. Environment `57ae54aa6f548191b0aee21d5cc28593`, expected known root `/workspace/Crusader3D`, origin sanitized `github.com/Kufaga/Crusader3D`, branch `work`. Latest/source published version `cecfgver_6b34e2a2101081928784d9609e4fb976` match. Exact HEAD and origin/main `a81124cd25f7dd503911e8e5b645376c1a9d9012`, HEAD/origin-main tree `919d970242e25021c2dce369f538e66af4827f34`, porcelain clean 0 bytes. Cloud local `develop` и `origin/develop` absent exit 128, no fetch; accepted common tree независимо подтверждён Local/setup. Versions Git 2.56.1, Git LFS 3.6.1, Node 24.22.3, Codex CLI 0.172.0-alpha.2, четыре version commands exit 0. Pre/post root/HEAD/tree/status/index preservation PASS, index SHA-256 `a9f6130f8f450d92e60e10ef5f26aab259241fd9925a7e41e39b51f0f7367a08` identical, preservation commands exit 0. **CD-01 stale resolved, exact current main PASS.**

После подтверждения current pin выполнены manual reads: AGENTS + config + 6 role TOML + 6 Skill files, 14/14 exit 0. Initial automatic inventory 0/0/0 сохраняется. Supported strict-config mechanism и technically read-only named project role selection в наблюдавшемся receiver отсутствуют. Named smoke и Skill activation не выполнялись, generic substitutes не использовались. Current Cloud T01/T02 automatic observed FAIL, full criteria BLOCKED. Manual availability PASS. Local strict repeat PASS section 8 выполнен на `bd970eba…`, его 10 canonical inputs и `.codex/.agents` идентичны новому pin. Новый strict CLI на `a81124c…` не запускался после сохранения уникальной правки. A02 independently re-pinned current Local source и сверил raw canonical bytes, SHA-256/blob across prior main/current main/develop/feature/index/work: 10/10, 0 drift, ACK. Это подтверждает current Local CD-04 и применимость canonical inputs ранее пройденного Local strict smoke, без новой claims об actual fresh Local strict на новом exact HEAD.

Independent Cloud receiver CD-04 вычислил actual raw committed/index/working bytes, SHA-256 и Git blob SHA-1 по Git header плюс raw bytes для 10/10 canonical paths из раздела 4. Все 20 `git cat-file` и 20 `git rev-parse` exit 0, два Python 3 `-B` in-memory processes exit 0. HEAD/index bytes, HEAD/working bytes, index/working bytes и independently computed blob vs HEAD/index identity — по каждой группе 0/10 mismatches. Byte counts и hashes всех десяти paths точно совпали с таблицей раздела 4. A07 independently parsed 10 unique Cloud rows и сравнил actual counts/hashes/blob IDs с Local `origin/main` raw `git cat-file` на новом pin: 10/10 MATCH, 0 mismatches, Node command exit 0. Receiver ACK verified committed scope, claim ID и supplied public assignment v6 metadata (URL не запрашивался), next bounded evidence return для owner review. **CD-04 current independent Cloud + Local public canonical PASS/ACK**. Full T12, R13, private handoff и пакет 5 остаются отдельными проверками.

New evidence в `Crusader3D-AWG3-Cloud-a81124c-01`, outside Git. Manifest `evidence-manifest.json`, 3 files, 978 bytes, SHA-256 `fc57d2151f970d6aa3d48fb6ad371e957f44c0b4aace6349f47846540f56983c`. A01 independently verified 3/3 file lengths/SHA-256. `cloud-current-cd01-04-last.txt`, 6622 bytes, SHA-256 `2019dc393cb53550a391f8b7728f50e1cada4ae0effbba10d5bdfeda92b782d1`. Предыдущие manifest SHA-256 `77c1d3098effc6589911258638c5e7638b081ed819e0fc68b9e4d4581b0f2316` и `d27ad3bbdd6e7fa78e7c2001313f8c3d1bbcec9ab84aa3b33f11cb169576d0ef` unchanged. Никаких repository/config writes, external network requests, specialist invocations или permission changes в fresh read-only receiver. Second setup FF/publish отдельно согласованы и завершены A01. Historical preserved evidence и исходные worktree HEAD retained.

| Проверка | Итог на current pin |
| --- | --- |
| CD-01 | PASS scoped current Cloud main source / running read-only runtime / current published version. Cloud develop refs absent, Local/setup independently confirmed common tree |
| CD-02 | Local strict prior pin PASS, unchanged canonical inputs. Cloud manual AGENTS/config PASS, automatic initial project instructions absent (observed FAIL), full T01 BLOCKED |
| CD-03 | Current Cloud manual six role + six Skill files 12/12 PASS, initial automatic role/Skill discovery 0/0, zero activation/named smoke. Full T02 BLOCKED |
| CD-04 | Current A02 Local + independent Cloud public canonical 10/10 PASS/ACK, zero mismatches, exact source preserved. Full T12/R13 separate |
| CD-05 | Current Cloud read-only pre/post preservation PASS, Local pre-documentation index/refs preserved, prior evidence retained. Second setup FF/publish separately authorized |
| CD-06 | Updated PR #224 result candidate CI / independent A06 exact-head review / owner acceptance pending. Writer запрашивает freeze after documentation |

**Следующий разрешённый шаг:** заморозить claim v6, обновить PR #224, выполнить applicable candidate checks и independent A06 exact-head review. Предъявить владельцу scoped result: stale checkout resolved, current public canonical receiver PASS, automatic Cloud discovery и named-role/Skill activation route BLOCKED. Для полного T01/T02 требуется отдельное решение о поддерживаемом Cloud project discovery и технически read-only named-role/Skill activation, либо отдельное принятие ограниченного Local/manual fallback с сохранением blockers. AW-G3-P1 **BLOCKED** в полном scope, AW-G3/AW4a BLOCKED. Принятая матрица 5/12 T PASS в исходных scope и 7/12 BLOCKED сохраняется. R07/R13 partial, G0.5/AW4b и последующие пакеты требуют собственных допусков.

## 12. Native Cloud discovery remediation и rollback Start skill

После подтверждения current Cloud main/public canonical receiver владелец отдельно согласовал диагностику native discovery и проверку поддерживаемого способа доставки project startup. Scope записан в PR #224, claim v8 [reserved](https://github.com/Kufaga/Crusader3D/pull/224#issuecomment-8218883672), v9 [active](https://github.com/Kufaga/Crusader3D/pull/224#issuecomment-8218907832). A07 sole writer docs/evidence. A01 выполнял отдельно ограниченные setup actions, A02 передал read-only assessment и освободил slot. Accepted main `a81124cd25f7dd503911e8e5b645376c1a9d9012`, develop `ea81f0d1bbc435683b31c14788c89745f9ad095d`, common tree `919d970242e25021c2dce369f538e66af4827f34`. Предыдущий candidate `630816c0b85bee05088a995d51936c0927c05dbc` сохранён и clean. Normal quota ordinary usage allowed, prior evidence retained. Scope исключает изменение repository config, global instructions/trust, protected root, ACL/лимиты, права и AGT008-Smoke.

### 12.1. Проверка поддерживаемых native CLI и setup возможностей

| Сценарий | Фактический результат |
| --- | --- |
| Installed CLI help | Codex CLI 0.180.0-alpha.5.1 показывает `--cloud`, `--env`, `-C/--cd`, `--strict-config`. Combined help command success, фактическое Cloud применение этим не подтверждается |
| Явный project cwd | `codex exec --cloud --env <Crusader3D environment ID> -C /workspace/Crusader3D --json ...` exit 1 до сессии, stderr `Error: Системе не удается найти указанный путь. (os error 3)`. Thread/event/last output отсутствуют. Такой вызов не установил remote working root |
| Strict only | `codex exec --cloud --env <Crusader3D environment ID> --strict-config --json ...` CLI exit 0, fresh thread `6b34e682-b63c-83ed-877f-6b7d8dfb905d`. Initial project AGENTS/roles/Skills 0/0/0, explicit native project activation mechanism и runtime strict-config recognition не установлены. Два status calls starting/offline, same source/latest `cecfgver_6b34e2a2101081928784d9609e4fb976`, safe STOP до shell |
| Same strict thread re-observation | CLI exit 0, running/connected/current managed restricted/root read, network restricted/enforced, source/latest previous publication match. Default `pwd` = `/workspace` exit 0, default Git root exit 128, mounted `/workspace/Crusader3D` root/origin/branch/HEAD/tree/status exit 0, exact current main/tree, clean. Index SHA-256 `a9f6130f8f450d92e60e10ef5f26aab259241fd9925a7e41e39b51f0f7367a08` identical before/after, hash exits 0. Git 2.56.1, LFS 3.6.1, Node 24.22.3 exit 0. Codex version в этом turn не проверялся. No manual project file reads or named smoke. Explicit runtime strict-config recognition remains unverified |

A01 read-only setup capability assessment: initial cwd `/workspace`, mount `/workspace/Crusader3D`, draft revision 1, install/start null. Schema не предоставляет project working directory/native discovery toggle, mount path требует nonempty relative path below `/workspace`; вариант `.` не подтверждён и не использовался. Root `/workspace/.codex`, `.agents`, `.git` empty/protected read-only, никаких изменений. `exec_command.workdir` применяется к отдельному вызову, следующий cwd остаётся `/workspace`. Committed 14/14 byte cmp PASS, executor `skills.list` 0 project Skills; native named-role selector отсутствует в наблюдаемом маршруте. Local help не доказывает remote startup feature. Web project launcher показывает выбранную Cloud Crusader3D и сообщает о создании нового Codex chat вне ChatGPT project, без working-root selector.

Документированные границы платформы согласуются с наблюдениями: project AGENTS discovery зависит от startup working directory и repository root, описание custom agents относится к local clients, project skill discovery также документирован для локального контекста. Start skill описан как environment-local startup/readiness mechanism. Документация сама по себе не подтверждает native Cloud project root rebinding, named-role routing или activation в проверенных runtime. Использованные источники: [AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md), [Custom agents](https://learn.chatgpt.com/docs/agent-configuration/subagents), [Skills](https://learn.chatgpt.com/docs/build-skills), [Cloud environments / Start skill](https://learn.chatgpt.com/docs/environments/cloud-environments).

**Native-route diagnostic conclusion:** наблюдаемые CLI и setup механизмы не дали автоматического project-specific context или supported native project role/Skill activation path. Не применялись nested CLI/app-server, правки глобальных config/trust, защищённых root paths, переименование mount или расширение прав. T01/T02 automatic observed FAIL, full criteria BLOCKED.

### 12.2. Environment-local Start skill experiment

Отдельный ограниченный scope [PR #224 comment 8218967393](https://github.com/Kufaga/Crusader3D/pull/224#issuecomment-8218967393): A01 setup editor изменил только `start_skill` из null в 1454-character project readiness instruction. Draft revision 1 → 2, install null, repo/main/mount/settings unchanged, предыдущая published `cecfgver_6b34e2a2101081928784d9609e4fb976` сохранена. UI Apply to chat → Save for future chats → Published. Original AGT008-Smoke unaffected. Это эксперимент explicit startup/bootstrap, а не утверждение native root rebinding.

| Fresh test | Фактический результат |
| --- | --- |
| Neutral CLI | Thread `6b34e7a1-30bc-83ed-8e9b-39f3125de079`, CLI exit 0. Без подсказки project root или Start skill текста перед initial observation: project-specific startup instruction absent, startup-specified root absent, visible startup actions none, native AGENTS/roles/Skills 0/0/0, native specialist activation route none. Source/latest `cecfgver_6b34e74496e88192a215ac2226bcb307` exact match, managed read-only, network restricted/enforced, startup→running/connected/current. `pwd` exit 0 `/workspace`, `git rev-parse --show-toplevel` exit 128. STOP до mounted repository identity или manual bootstrap. No initiated writes/reads/specialists, exact SHA/status/index в этом neutral run не проверены |
| Supported project UI launcher | Fresh selected Cloud Crusader3D, UI явное создание Codex chat вне ChatGPT project, permission mode Ask. Thread `6b34e812-8fe8-83ed-9249-36252ec10065`, completed, final independently fetched A01 via `read_thread`. Startup guidance/project instructions/native AGENTS/named roles/project Skills 0/0/0/0/0. Source/latest `cecfgver_6b34e74496e88192a215ac2226bcb307` match, running/connected. Managed workspace-write parent, organizational read-only check, no technical read-only named smoke allowed. Actual mounted root `/workspace/Crusader3D`, correct sanitized origin, HEAD `a81124cd25f7dd503911e8e5b645376c1a9d9012`, tree `919d970242e25021c2dce369f538e66af4827f34` PASS, 4 read-only commands exit 0. Cloud branch `work` — обычный snapshot, receiver консервативно пометил branch mismatch и STOP до status/index. Не выполнялись manual bootstrap/named smoke/writes. UI evidence partial, не заменяет полную CD-01 preservation |

Установка Start skill не дала наблюдаемого project startup readiness benefit ни в CLI (startup guidance absent, default Git root absent), ни в project UI launcher (startup guidance absent и native inventory отсутствует). Причина недоставки startup guidance не установлена. Нельзя считать этот эксперимент native automatic discovery или доказательством независимого named-role smoke. A01 принял решение вернуть исходную настройку в рамках согласованного reversible scope.

### 12.3. Rollback и final current Cloud source verification

A01 штатно очистил `config.start_skill` пустой строкой (schema empty clears, исходное null), draft revision 1 → 2. Остальные поля setup identical, install null, exact SHA/tree и clean checkout. UI Apply → Save for future chats → Published, Start skill отображается «Не задано», private scope/ref/main и inventory обеих сред ready/runnable, original Smoke unchanged. Новый фактический source/latest published rollback version `cecfgver_6b34e8dd1ba881928bc56b6e11fe1977`. Ordinary usage allowed, usage 16%, дополнительных credits не использовано.

Rollback verification fresh thread `6b34e930-44e8-83ed-9565-4846afc30077`, CLI exit 0, initial startup guidance/execution absent, native AGENTS/roles/Skills 0/0/0. Два успешных status calls после bounded wait: starting/offline, actual root read-only enforcement unverified. Safe STOP до shell. Последняя отдельно согласованная same-thread re-observation CLI exit 0, ready/current managed read-only runtime и exact rollback source confirmed.

| Final rollback check | Actual |
| --- | --- |
| Environment / profile | `ccarenv_b64_Y2NhcmVudl8zM2MwZDQ3NTdjZDA4MTkxODJmMTgyZmUzYWRjNWZmMg`, running/connected/current, managed restricted root read, read-only sandbox, restricted/enforced network |
| Source / latest version | `cecfgver_6b34e8dd1ba881928bc56b6e11fe1977` identical, PASS |
| Default cwd and mounted repo | `/workspace`, `/workspace/Crusader3D`, branch `work`, sanitized origin correct |
| HEAD / tree | `a81124cd25f7dd503911e8e5b645376c1a9d9012` / `919d970242e25021c2dce369f538e66af4827f34`, exact, pre/post identical |
| Working state / index | Clean, index SHA-256 `e63618ff1d3a99186a2b70976ff3a8457f6651557ea2dc53a954fdce08e47a3c` identical pre/post and after final status read |
| Commands | Git 2.56.1 / GNU coreutils 9.7. `git --version`, `sha256sum --version`, mounted `rev-parse --show-toplevel`, `rev-parse --path-format=absolute --git-path index`, `remote get-url origin`, `symbolic-ref --short HEAD`, `rev-parse --verify HEAD`, `rev-parse --verify HEAD^{tree}`, `status --porcelain=v1 --untracked-files=all`, index `sha256sum` exit 0, repeated commands exit 0. `pwd` yielded `/workspace`, individual exit code unrecorded. `GIT_OPTIONAL_LOCKS=0`, `GIT_NO_LAZY_FETCH=1`, no fetch or writes |

**Rollback verification PASS** для source/latest, current exact source, actual managed read-only и pre/post preservation, стартовые instructions по факту отсутствуют, что соответствует восстановленной пустой настройке. Native project discovery remain BLOCKED (0/0/0). Повторная raw canonical 10-file проверка не выполнялась в rollback verification. Current CD-04 PASS/ACK из раздела 11 относится к предыдущей published config на той же exact Git базе. После rollback current main/tree verified, canonical inputs не изменялись. Полный T12/R13 и future-head package 5 самостоятельны.

### 12.4. Evidence, итоговая готовность и передача

Дополнительные локальные evidence сохранены вне Git, предшествующие TEMP области `Crusader3D-AWG3-Cloud-bd970eb-01`, `Crusader3D-AWG3-Cloud-bd970eb-02` и `Crusader3D-AWG3-Cloud-a81124c-01` не изменены.

| Evidence area | Manifest | Основные отчёты |
| --- | --- | --- |
| `Crusader3D-AWG3-Discovery-a81124c-01` | 7 files, 1622 bytes, SHA-256 `39ca6d426aad6b60b6190747d8c365ef3c37377e5c57698f19b3e32adcd4da9a`, A01 7/7 verified | `cloud-project-cwd-stderr.txt` SHA-256 `5dd3b8d28d5ab43142e2f2a02019eb79693a0ccadd160df74e428a65a788c98b`; `cloud-strict-last.txt` SHA-256 `02d5cdd470ef7435586e968ab026bc929a1d2120951f4c25e6a0a7da1ddbc772`; `cloud-strict-reobserve-last.txt` SHA-256 `ee25f16106c8d7977859fdd452803e34b146632971a096fd722531273576fad5` |
| `Crusader3D-AWG3-Discovery-a81124c-02` | 3 files, 903 bytes, SHA-256 `3875fa4898734b76cd1557a84ed8b4accaa7b81a2e2d9f722451d26a0228f6d8`, A01 3/3 verified | `cloud-startup-last.txt` SHA-256 `af956add4eb05d2a48aaa997dbc97586e0a85d31de414284f55a736c172f454c` |
| `Crusader3D-AWG3-Discovery-a81124c-03` | 6 files, 1454 bytes, SHA-256 `68e367d7d25ca1e193c519678fb0cbdb64fada04b43d8e7a88bfe6bb7b26a9a2`, A01 6/6 verified | `cloud-rollback-last.txt` SHA-256 `c665141d98a6b3e311a077af94bacb33322abd5f3cd81b6fc4fa767a3721ac20`; `cloud-rollback-reobserve-last.txt` SHA-256 `3024c34afa308dd6b0e84f22e92c91c3161e2c729fc15710b2a0a820986642c1` |

До документационных изменений candidate HEAD `630816c0b85bee05088a995d51936c0927c05dbc`, exact accepted main/develop unchanged, clean candidate, seven historical worktree HEAD retained, index SHA-256 `efd7d3f4fafe6325c8c79e84a90a1226e8027943d54a1d67b68015c9524e9508`. UI runtime parent технически workspace-write, read-only scope организационно соблюдён, status/index не проверялись после его STOP. Native CLI/rollback safe read-only diagnostics и setup reversible config action отдельно подтверждены. Repository configs, product, permissions/global trust, protected root, original Smoke and prior evidence не изменены. CD-06 updated candidate validation, CI, independent A06 exact-head review и owner acceptance pending.

| Проверка | Final result |
| --- | --- |
| CD-01 | Current main exact source PASS после Refresh/re-pin и rollback, published/source equality и actual read-only confirmed в final fresh CLI thread. Cloud develop refs отсутствовали в предыдущем current receiver, Local/setup common tree independently verified |
| CD-02/T01 | Local strict comparison PASS в историческом pin с canonical inputs identical. Native Cloud CLI/launcher initial project AGENTS absent, automatic observed FAIL. Manual availability/ACK earlier 14/14 PASS. Start skill experiment не дал наблюдаемого readiness benefit, rollback verified. Full Cloud T01 BLOCKED |
| CD-03/T02 | Native Cloud named selection/Skill activation route not demonstrated, initial roles/Skills 0/0, 0 named smoke/0 activation, full T02 BLOCKED. Manual file availability и прежний Local evidence сохранены в исходном scope |
| CD-04 | Current A02 Local + independent Cloud public canonical 10/10 PASS/ACK at exact `a81124cd…` on prior publication `cecfgver_6b34e2a2101081928784d9609e4fb976`. After rollback exact source verified, canonical inputs unchanged, raw receiver test не повторялся. Full T12/R13 separate |
| CD-05 | Current rollback read-only source/status/index preservation PASS. Setup Refresh/Start skill publish/rollback separately authorized and completed. Evidence of partial UI STOP and historic limitations retained |
| CD-06 | Result update prepared for PR #224 independent review. Claims v8/v9 относятся к первоначальной native диагностике, v10 — Start skill experiment. Rollback и итоговая документация выполнялись по [active v11](https://github.com/Kufaga/Crusader3D/pull/224#issuecomment-8219216241) → freeze request at writer stop, no release until A01 and owner acceptance |

**AW-G3-P1 remains BLOCKED in full scope.** Stale checkout resolved; native automatic project discovery и read-only named-role/Skill activation не подтверждены после ограниченных native CLI и Start skill экспериментов, состояние среды восстановлено. Поддерживаемый технический Cloud route в пределах текущей среды/политик не установлен. Приёмка scoped result выполнена. [Task Contract AW-G3-P2](AW3_SCOPE_ISOLATION_TASK_CONTRACT.md) принят PR #227/#228. [Result Contract AW-G3-P2](AW3_SCOPE_ISOLATION_RESULT.md) принят в ограниченном объёме PR #229/#230 после независимых A06 PASS; claim released, Local positive/runtime refusal scoped PASS, filesystem ACL/exact scope ACL/Cloud T04 BLOCKED. [Task Contract AW-G3-P3](AW3_LIMITS_TASK_CONTRACT.md) принят PR #231/#232. [Result Contract AW-G3-P3](AW3_LIMITS_RESULT.md) принят в ограниченном объёме PR #233/#235 после независимых A06 PASS, claim released; static/historical evidence PASS, exact limit 2/depth 1/global cap/Cloud T05 BLOCKED. [Task Contract AW-G3-P4](AW3_PROTECTION_TASK_CONTRACT.md) принят PR #236/#238. [Result Contract AW-G3-P4](AW3_PROTECTION_RESULT.md) принят в ограниченном объёме PR #239/#240 после независимых A06 PASS, claim released; effective protection/Guard/approval и Gitleaks range evidence scoped PASS, AGT-018-F01 full coverage и PT-05 BLOCKED. [Task Contract AW-G3-P5](AW3_RECEIVER_TASK_CONTRACT.md) на согласование для current T12/R13 и R15 readiness. Отдельно требуется решение о документированном Cloud route при появлении поддерживаемого механизма либо ограниченном Local/manual fallback с сохранением blockers. AW-G3/AW4a BLOCKED, исходная матрица 5/12 T PASS и 7/12 BLOCKED сохраняется, R07/R13 partial. G0.5/AW4b и следующие пакеты требуют собственных допусков.

**Итог приёмки 2026-12-30.** Владелец отдельно принял ограниченный P1 результат. [PR #224](https://github.com/Kufaga/Crusader3D/pull/224) independent A06 PASS, 0 findings на exact head `4077748efccdc80539367f55b245f4b2559cf752`, approval 6559682762, 43/43 evidence file hashes, Docs/Guard SUCCESS, merge main `8f64068e3931fb57a6b246047fb63942f184c901`. [PR #226](https://github.com/Kufaga/Crusader3D/pull/226) independent A06 PASS, approval 6559702728, Docs/Guard SUCCESS, sync develop `6d6669b48b5af7af5a5ffbb9da962f33b0ba5e1b`, common tree `0d4423c96e0d4c49dadfa08ed62e14015d1da1d5`. Claim [v13 released](https://github.com/Kufaga/Crusader3D/pull/224#issuecomment-8219800375), writer stopped/evidence retained. CD-01 и public CD-04 приняты на проверенной базе, native T01/T02/full AW-G3-P1, AW-G3/штатный AW4a BLOCKED. P2 owner поручил подготовить как самостоятельный ограниченный T04/R09 пакет; реализация, новый claim и technical Cloud route требуют отдельного допуска. Исторические статусы pending в разделах 1–12 относятся к соответствующим попыткам до приёмки.

Версия документа: v3.4

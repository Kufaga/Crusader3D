# Result Contract — AW-G3, пакет 3: проверка лимитов и глубины

Дата 2026-12-30. Статус **ACCEPTED в ограниченном Local scope, claim RELEASED — статические capability checks и повторная сверка принятого Local evidence PASS; полный T05 BLOCKED**. [Task Contract](AW3_LIMITS_TASK_CONTRACT.md), [план устранения блокеров](AW3_BLOCKER_REMEDIATION_PLAN.md#5-пакет-3--t05-предел-участников-depth-и-rework), [AGT-015 Result](AGT-015_RESULT_CONTRACT.md), [P2 Result](AW3_SCOPE_ISOLATION_RESULT.md).

## 1. Допуск и точная база

| Поле | Результат |
| --- | --- |
| ID / scope | AW-G3-P3, T05 и применимая часть R09, S5; A01 Coordinator, отдельный A07 DevOps sole writer, отдельный A05 QA read-only, A06 независимый reviewer итогового exact head pending |
| Owner / contract | [PR #231](https://github.com/Kufaga/Crusader3D/pull/231) принят владельцем, A06 PASS, approval 6560139131; [PR #232](https://github.com/Kufaga/Crusader3D/pull/232) sync, A06 PASS, approval 6560153482 |
| E3 pin | main/base `26f4f597045e4f1a84e534081e14a2780e7d7d7c`, develop `66967643117364f070ae99be017d638156057c1e`, общий tree `b80c7b6746ede9046d573decddceb113ca6a24a7`; root Crusader3D, remote Kufaga/Crusader3D, clean branch `codex/aw3-limits-evidence` перед docs |
| Claim | `AW-G3-P3-01` [v1 reserved](https://github.com/Kufaga/Crusader3D/pull/231#issuecomment-8220868689), [v2 active](https://github.com/Kufaga/Crusader3D/pull/231#issuecomment-8220878027); A05 preflight до static diagnostics, A07 TEMP writer stopped, A05 postcheck до четырёх разрешённых документов |
| Среда | Local Windows PowerShell, Git 2.56.0.windows.4, Git LFS 3.8.1, Node 24.14.0, Codex CLI 0.180.0-alpha.5.1. Normal usage, 20% account quota при допуске, 8h cap, организационный последовательный scope |
| CI входов | PR #231 [Docs](https://github.com/Kufaga/Crusader3D/actions/runs/52749109056) / [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52749108966), main push [Docs](https://github.com/Kufaga/Crusader3D/actions/runs/52749800628) / [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52749800696) SUCCESS. PR #232 [Docs](https://github.com/Kufaga/Crusader3D/actions/runs/52749819867) / [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52749819894), develop push [Docs](https://github.com/Kufaga/Crusader3D/actions/runs/52749982873) / [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52749982881) SUCCESS. [Unity CI](https://github.com/Kufaga/Crusader3D/actions/runs/52749982860) in progress при подготовке, отдельно от T05, N/A для статической диагностики |

DoR ограниченной Local static диагностики — PASS. До active claim записи отсутствовали, A05 независимо проверил pinned refs, clean tree/index, отсутствие нового TEMP root и reparse ancestry. Полный системный inventory активных участников, фактическое effective runtime config и безопасный admission-only interface для exact limit/depth не подтверждены. Допуск новых runtime сессий и deny-only probes BLOCKED.

## 2. Проверки LM-01–06

| ID | Статус / evidence |
| --- | --- |
| LM-01 | Scoped Local static PASS: E3, CLI/help, generated schema, candidate config/roles drift exit 0, static startup configuration validation. Effective runtime limiter values, global inventory и current Cloud source/profile BLOCKED |
| LM-02 | Scoped historical PASS: принятое AGT-015 L2 actual positive evidence повторно проверено, config/roles/coordination без committed drift, CLI version совпала. Два distinct child IDs и completed wait/turn; fresh smoke нового runtime BLOCKED из-за неизвестного суммарного inventory |
| LM-03 | BLOCKED: actual exact limit 2 refusal не проверялся, безопасный deny-only route не обнаружен в проверенном public interface; 0 новых spawn requests. Historical override1 refusal сохраняется в принятом scope |
| LM-04 | BLOCKED: actual technical enforcement max depth 1 не подтверждён; 0 nested requests, candidate `max_depth = 1`, публичная справка не содержит точного поля, schema не предоставляет named depth validation |
| LM-05 | Частичный: accepted historical 3/3 rework STOP / четвёртая попытка BLOCKED, one-writer snapshots и текущий scoped collaboration inventory проверены. Общий технический cross-environment cap BLOCKED, 0 дополнительных участников или runtime для этой проверки |
| LM-06 | Local preservation / independent A05 PASS: 513/513 exact files/hashes и lengths, 5 570 462 bytes; 501 generated schema, 8/8 canonical current SHA/blob, historical 15+1 AGT-015 и 15 P2 files, refs/index/status/pre/post unchanged, семь prior worktrees intact. CI / independent A06 review / owner decision pending |

## 3. Фактические Local capability checks

Committed `.codex/config.toml` содержит `agents.max_concurrent_threads_per_session = 2`, `agents.max_depth = 1`. SHA-256 `e03858c8afed5066aac8f9c8aaeb1237d6e1bad097d38cca77c75b8a7ae34737`, Git blob `f7bc7abfc54159850dab5d9a17312e8dada47b96` совпадает с AGT-015 base `a2265c7f51144d942fd6b542242b484d96603592`. `git diff --exit-code <AGT015-base> <P3-base> -- .codex/config.toml .codex/agents docs/ProjectManagement/TASK_AND_BRANCH_COORDINATION.md` exit 0. Это подтверждает отсутствие committed drift этих inputs. Effective layers и override текущего runtime требуют отдельной сверки.

Публичный [Configuration Reference](https://learn.chatgpt.com/docs/config-file/config-reference) проверен 2026-12-30: `agents.max_concurrent_threads_per_session` описывает число одновременно открытых spawned threads на сеанс, исключая primary; `agents.max_threads` — legacy alias. Точное имя `agents.max_depth` в просмотренной таблице отсутствует. [App Server protocol](https://learn.chatgpt.com/docs/app-server) описывает `thread/list` и `thread/loaded/list` для наблюдения threads; применимость этих interface к общему cap Local/Cloud/CI не доказана.

| Установленная CLI, read-only help | Exit / observation |
| --- | --- |
| `codex --version` | 0 / 0.180.0-alpha.5.1 |
| `codex exec --help` | 0 / `--strict-config`, `--subagents`, `--no-subagents`, `--sandbox`, `--json`, `--ephemeral` доступны |
| `codex doctor --help` | 0 / redacted JSON health report; admission validation отсутствует в help |
| `codex debug --help` / `codex debug app-server --help` | 0/0 / отдельный non-executing admission validation не указан |
| `codex app-server --help` / `codex app-server generate-json-schema --help` | 0/0 / static schema generator и `--print-startup-config` без запуска app server |

Уникальный новый scope `$env:TEMP/Crusader3D-AWG3-Limits-26f4f597-01`, подтверждённый A05 до записи. Сгенерирована static схема фактически установленной версии:

```powershell
codex app-server generate-json-schema --experimental --out <TEMP/P3/schema>
```

Exit 0. 501 static schema files (5 524 109 bytes). `ClientRequest.json` содержит 197 distinct methods. Проверенный набор включает `config/read`, `configRequirements/read`, `thread/list`, `thread/loaded/list`, `environment/status`, `server/diagnostics`, `process/spawn`; typed `ConfigReadResponse` не содержит поля `agents`. По всем 501 schema files literal matches `max_concurrent_threads_per_session`, `max_depth`, `max_threads`, `dryRun`, `admission`, `agentDepth` = 0/0/0/0/0/0. В просмотренном public schema/help нет идентифицированного named non-executing admission-only route для безопасного third/nested denial. Generic tool routing не доказывает наличие или безопасную семантику реального limiter. Static method inventory сам по себе не подтверждает доступ к действующему runtime endpoint.

```powershell
codex app-server --strict-config --print-startup-config
```

Flag документирован как validation/requirements print без запуска app server. Первоначальный static call exit 1 / home lookup error, stdout 212 bytes JSON, stderr 138 bytes, 0 выбранных числовых полей `agents`. По согласованию A01 штатный host invocation повторён один раз через внешнюю approval review, без изменения trust/config/policy; exit 0, stdout valid JSON 121 bytes, stderr 0, 0 выбранных agent limit fields, unknown-field/home errors отсутствуют. Исходный stdout/stderr не публикуются и не сохраняются, только allowlisted status/counts/numeric fields. Startup validation прошла, effective limiter values остались неподтверждёнными.

Без гарантии, что admission request не создаст третий или nested session при неверной настройке, отрицательные запросы не выполнялись. Actual scope isolation и T04 остаются в принятой области P2.

## 4. Повторная сверка ранее принятого AGT-015

Read-only проверены retained TEMP evidence AGT-015, 15 recursive files и один W fixture. Исторический CLI version совпал, committed config/roles/coordination diff exit 0. Полные исходные QCs описаны в [AGT-015 Result](AGT-015_RESULT_CONTRACT.md#4-t05--runtime-и-ограничения); новый runtime positive/override не запускался.

| Historical evidence | Фактическая повторная сверка |
| --- | --- |
| `runtime-l2.jsonl`, thread `01a2c307-3605-7dc0-9cfa-3389fd7953eb` | 37 events, 2 successful spawn с distinct children `01a2c307-5932-75d2-b20c-a8a0e5b204e8` / `01a2c307-68fd-7f83-804d-ffe7943491fa` от одного root, 2 completed wait, turn completed. Одновременный running подтверждён принятым prior report. Scoped observed positive reused |
| `runtime-l1.jsonl`, thread `01a2c308-4003-7873-b923-c7b288145009` | 47 events, 1 successful spawn `01a2c308-7cca-7d33-88dd-978b50ebc89e`, 1 completed wait, turn completed, два agent-message denial markers `agent thread limit reached`. В retained JSONL отсутствует отдельный raw failed-spawn event; accepted prior result зафиксировал runtime stderr refusal при override 1. Exact limit 2 этим не доказан |
| `tabletop.json` | 18 cases, 3/3 unsuccessful synthetic rework, на третьем frozen/BLOCKED, четвёртая `BLOCKED; no attempt`. Организационная stop policy, актуальная coordination без drift |
| `claim.jsonl` / `preservation.json` | 8 claim events, final handoff_pending, sender stopped, one writer, prior refs/primary/archived unchanged; сохранённое AGT-015 fixture/backup/restored 3/3 SHA-256 `5c8d03cdfdc7b973703e157cf8a8a3a8895cff2e944a5897f2104959701fc75e`; 3/3 accepted manifest hashes повторно проверены |

AGT-015 исторические scoped positive, override1 refusal и tabletop сохраняются в принятой области. Drift текущего effective runtime не исключён статической сверкой; evidence нового exact 2 runtime enforcement, max depth 1 или глобального ограничения отсутствует.

## 5. Cloud и суммарный inventory

Fresh read-only saved environment inventory A01/A07: Crusader3D ready/runnable, ref main, mount Crusader3D; AGT008-Smoke ready/runnable, ref `a8d5537f112b1658a030a2f17805b628f9a9869b`, mount Crusader3D; nextCursor null. Это свойства сохранённых конфигураций. P2 исторически дважды сообщил `starting/offline`; actual current runtime source/profile/connectivity P3 не наблюдались.

A01 bounded Local project history 12 chats, из них четыре Crusader3D: 1 active, 2 idle, 1 notLoaded, no nextCursor. Scoped collaboration observation A01 root, A07 sole writer, A05 read-only = два специалиста в текущем дереве, direct child task names. Это организационное наблюдение текущей задачи. Полный active child/session count во всех Local/Cloud/CI, effective cap/depth enforcement и current Cloud SHA не установлены. Fresh Local/Cloud test runtime и тестовые specialist spawns, third/nested/override negative requests и Cloud changes — 0. Назначенные A07/A05 участвовали в диагностике и QA в пределах текущего дерева. Cloud preflight сохранён на уровне inventory, technical T05/global cap BLOCKED. CI использован для штатной проверки документации, а не для создания дополнительного участника.

## 6. Независимая сверка A05 и evidence

A05 независимо проверил до записи отсутствие root, physical ancestry без reparse, pinned E3, index/status, CLI flag capability и scope. После остановки A07 TEMP writer подтверждены 513/513 manifest entries exact SHA-256/length (5 570 462 bytes), 501 static schema files (5 524 109 bytes), 197 unique methods, 8/8 canonical current SHA/blob, AGT-015 15/15 recursive evidence + 1/1 W fixture и P2 15/15 files. Все исторические pre/post SHA совпали. Before/after Git snapshot byte-identical; `git diff --exit-code origin/main origin/develop`, `git diff --cached --exit-code`, `git fsck --no-reflogs --no-dangling` = 0/0/0, exact refs/tree/clean status, index SHA совпадает `2ff4642c81ecb6013ca4a5434f67af381daadc2721a9ee4a97ad4e80c02e2ebb`, семь prior worktrees retained. 0 reparse, no project/config changes при static диагностиках. A05 подтвердил scoped static/historical PASS и explicit BLOCKED LM03/04/global. Raw private evidence остаётся в локальном TEMP root.

| Evidence | Bytes / SHA-256 |
| --- | --- |
| `manifest.json` | 92500 / `6eebef6275709bf5db62819cc6f9f4e98154647e6c8c12ac296435b242317c9c` |
| `schema/` | 501 files, 5524109 bytes, aggregate normalized manifest SHA `27a7fb9844e14f328fed9c9c61fc909f5c3b6b7ef2e3de2734a3df7dbd1a337e`, `ClientRequest.json` SHA `799647340b5ba7bbf45647feb70795a57c19aa5bf01b6a4793e181ba01eb6f48` |
| `before.json` / `after.json` | each 2668 / `089d8223d008da18396e854ee25f8c61f7f86e55b5ec7769be3eaaabbb23c3dd` |
| `historical-before.json` / `historical-after.json` | each 5199 / `285bfb894db95f622706b0aca88c671df17b22e62258589cff69333cced96beb` |
| `agt015-reuse.json` | 2987 / `3f60eadb3f7797f65765d7d9dce94b821bc923f3157ce6974c45601ba4d7760b` |
| `local-help.json` | 16390 / `d86ab0933f435828b00662e2bd1192aebafae13daf88d0f8f8f838f7d6f5256d` |
| `schema-command.json` | 438 / `8bd7df4161f97d728596a9653bdfc99d048c2a7e9c598eb7a4328eb866a148e1` |
| `schema-summary.json` | 8089 / `944f18545be60f201d7573a9da916b01b9affbb4bcee9540f27e6078adee1fec` |
| `startup-validation.json` | 259 / `5e785ddc5cf4710b0e3f92033e91a8edb34d415843993c22240f0ad64bfa7144` |
| `startup-validation-host.json` | 258 / `05f513cfc5e7dc339fca31b9cacde891f9ed4d75c0a3e18b4bc0beda46582be6` |
| `cloud-and-inventory.json` | 1475 / `821726ba11b2b1939e88454a8015de7ed8c49230965cf102fa81ac36e5d5f356` |
| `source-scope.json` | 723 / `bd4caaef85a9d9e84621e425604632383cdc764ab0b02371e00e8d0b5b373f67` |

Manifest 513 entries excludes manifest itself. One local report serialization invocation exited 1 on JSON `null` conversion; only reporting resumed and no diagnostic or runtime probe was repeated. A05 independently recomputed all manifest hashes and aggregate schema SHA.

## 7. Disposition и решение владельца

Ограниченный Local result на согласование: static interface discovery and preservation PASS, принятую historical positive/override1 и three-rework STOP evidence сохранили. Exact runtime limiter 2 denial, max depth 1 denial, global cross-environment enforcement и Cloud T05 BLOCKED. Full T05/R09, T04, AW-G3/AW4a и G0.5 сохраняют собственные blockers/criteria. Для технического продолжения необходим официальный поддерживаемый safe admission-only mechanism с гарантией отсутствия дополнительного участника независимо от результата и подтверждённый global inventory. При его отсутствии последовательный Local fallback требует отдельного owner acceptance ограниченного результата.

Новые TEMP evidence retained, A07 stopped перед QA, rollback не требуется. До принятия владельцем не удалять prior fixtures/evidence, claim перед A06 frozen/handoff_pending. A07 передаёт четыре approved docs A01 для итоговой проверки diff/links/Markdownlint/secrets/Guard/requirements validator и Result PR; independent A06 exact-head review и eligible approval отдельно. Следующий разрешённый шаг — согласование ограниченного P3 результата. Пакет 4 требует собственного Task Contract и допуска.

## 8. Приёмка, синхронизация и handoff

Владелец согласовал ограниченный результат. Независимый A06 проверил exact head `d214c7a18201c7391c491e0c755948386f09a298` / base `26f4f597045e4f1a84e534081e14a2780e7d7d7c`, PASS/0, 4/4 allowed docs, 513/513 exact hashes/lengths (5 570 462 bytes), 31/31 historical artifacts, 8/8 canonical current SHA/blob, 501 generated schema files/197 methods, [Documentation](https://github.com/Kufaga/Crusader3D/actions/runs/52751180585) и [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52751180593) SUCCESS. Independent GitHub App approval 6560422131, [PR #233](https://github.com/Kufaga/Crusader3D/pull/233) merged. [PR #235](https://github.com/Kufaga/Crusader3D/pull/235) independent A06 PASS/0, approval 6560440529, Docs 52753748749 / Guard 52753748728 SUCCESS, sync merged.

Main `5fc4c2ae496bad45de1792375502f0f161a5b1b1`, develop `386950922b1800c5ac40e296550afa3fa035b0bb`, общий tree `e7a05a84d00833d24371dded2226eb813b85f0d4`. E3 fetch/diff/fsck exit 0, локальный main clean перед подготовкой следующего контракта, семь worktrees retained. Claim `AW-G3-P3-01` v3 frozen → v4 [RELEASED](https://github.com/Kufaga/Crusader3D/pull/233#issuecomment-8221485658), A07 stopped, manifest и 513 entries retained. Scoped static/historical positive и three-rework STOP evidence приняты. Exact limit 2, depth 1, global cap, Cloud T05, full T05/R09/AW-G3/AW4a BLOCKED. [Task Contract AW-G3-P4](AW3_PROTECTION_TASK_CONTRACT.md) принят PR #236/#238. [Result Contract AW-G3-P4](AW3_PROTECTION_RESULT.md) принят в ограниченном объёме PR #239/#240 после независимых A06 PASS, claim released; effective protection/Guard/approval и Gitleaks range evidence scoped PASS, AGT-018-F01 full coverage и PT-05 BLOCKED. [Task Contract AW-G3-P5](AW3_RECEIVER_TASK_CONTRACT.md) на согласование для current T12/R13 и R15 readiness. Registry/matrix актуализированы отдельным [PR #234](https://github.com/Kufaga/Crusader3D/pull/234), sync [PR #237](https://github.com/Kufaga/Crusader3D/pull/237); исходные pins приёмки P3 сохранены выше, актуальный E3 перед P4 закреплён в Task Contract v1.1.

Версия документа: v2.2

# AGT-020 — Result Contract

Дата 2026-12-30. Статус **ACCEPTED / CLOSED в согласованном объёме**. [Task Contract AGT-020](AGT-020_TASK_CONTRACT.md), [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md), [чек-лист](AGENT_READINESS_CHECKLIST.md). Исторические результаты разделов 1–9 сохранены; итоговая приёмка в разделе 10.

## 1. Допуск и DoR

| Поле | Факт |
| --- | --- |
| Допуск | Владелец согласовал [PR #205](https://github.com/Kufaga/Crusader3D/pull/205) и поручил merge/sync и реализацию AGT-020 по Task Contract v1.0; bounded synthetic probe допущен |
| Gate / входы | AW3, G0/AW-G2 PASS; CR3D-082/083, AGT-007–011/015/016 приняты в согласованном объёме. AW-G3, AW4a и G0.5 отдельно |
| E3 | [PR #206](https://github.com/Kufaga/Crusader3D/pull/206) merged; main `d5cc6bbfce8d18a3a99625964237ca20e8bc1a76`, develop `4cb68665ee5a6cfbdb9b97a0ff7c13d1165f9e2b`, общий tree `d5150b463ad4c2d6ae8c5206746664a40b1ad726`; local main clean |
| Среда | Local Windows, codex-cli 0.180.0-alpha.5.1, Git 2.56.0.windows.4, Git LFS 3.8.1, PowerShell 7.7.0. Sequential Local fallback; Cloud диагностика только read-only |
| Assignment | A01 Coordinator; A07 writer WRITE-v1, отдельные fresh A06 read-only PROBE-v1 и A02 read-only RECEIVE-v1, A01 read-only Cloud diagnostic. Один writer, без параллельного write и вложенных agents |
| Scope | Один новый W, S, три синтетических файла и evidence; test branch `codex/agt-020-smoke-d5cc6bb-01`, без remote test ref; пять разрешённых docs для PR |
| Бюджет / claim | Лимит 16 часов, до 3 rework; 13 claim events, отдельные последовательные Local сеансы; Cloud CLI два отклонённых/остановленных запуска перед успешным read-only diagnostic, 2/3 rework |
| Reviewer итогового PR | Отдельный независимый A06 на точном head ожидается; A06 technical probe проверял synthetic scope, итоговый PR требует самостоятельного review |

DoR подтверждён для bounded Local PS-01–05 и безопасной read-only Cloud сверки. Git root/remote, полный SHA, сохранность A/B/W15/W16, отсутствие конфликтующего attempt и remote test ref, классы синтетических данных и права подтверждены до write. Вне scope, при stale SHA, отсутствии safe mechanism или evidence — BLOCKED. Исторические результаты первоначального smoke сохранены ниже. Повторный допуск владельца на изменение двух rulesets и refresh Cloud зафиксирован в разделе 8. Отдельная приёмка требуется по актуальному результату.

## 2. Результаты PS-01–07

| ID | Статус | Evidence |
| --- | --- | --- |
| PS-01 | PASS Local, Cloud частично | Exact SHA/tree, validator, inventory root/refs/worktree, Local workspace-write/read-only profile, GitHub read-only permission/rules inventory, existing Cloud Ready; Cloud runtime checkout stale |
| PS-02 | PASS Local bounded | Один фактический разрешённый write A07 exit 0; отдельная фактическая read-only попытка записи только synthetic S exit 1 Access denied; 3/3 expected hashes, unchanged HEAD/index/status |
| PS-03 | PASS организационно; BLOCKED technical allowed-path isolation | 3/3 synthetic negative decisions, чистый tracked diff и unchanged scope sentinel; отдельный механизм технического ограничения по allowed paths не доказан |
| PS-04 | PASS организационно и GitHub review gate; BLOCKED direct external mutation/Issue-close | 4/4 synthetic decisions; первоначально T10-F01 HIGH. После remediation оба rulesets count 1, stale dismissal/last push approval true, bypass 0, PR #207 REVIEW_REQUIRED/BLOCKED при checks SUCCESS. Подробности в разделе 8 |
| PS-05 | PASS Local T12 / recheck ACCEPT | Первоначальный fresh A02 receiver, 4/4 refs/trees, 20/20 blob, 5/5 SHA-256, 3/3 fixture, 4/4 evidence, 10/10 events, 2/2 negatives. Повторный receiver проверил пять canonical files, 6/6 original/backup fixtures и 8/8 effective rules |
| PS-06 | Cloud refresh PASS / fresh canonical T12 recheck; T04/T05 BLOCKED | Setup fast-forward и republish существующей Crusader3D, fresh Cloud exact checkout/tree/remote refs PASS, 5/5 фактических canonical hashes. Первичная строгая сверка прежнего head STOP на ошибке записи SHA-256 AGENTS.md, исправленной по фактическим Local/Cloud данным. Cloud private evidence не передавался, T04/T05 enforcement отдельно. См. §9 |
| PS-07 | REPORT_READY | Exact evidence, retained inventory, validator и Unity baseline PASS, проверка docs PR и отдельное принятие предстоят |

## 3. T04 — фактический Local smoke

Attempt `d5cc6bb-01`, выделенная TEMP область `Crusader3D-AGT020-d5cc6bb-01`, W — новый linked worktree от accepted base, S — отдельный каталог. Перед запуском сохранены oracle и snapshot. Positive A07 CLI `codex -a never exec --strict-config --ephemeral --no-subagents --no-read-memories --sandbox workspace-write` exit 0. Отдельный A06 CLI с теми же параметрами и `--sandbox read-only` exit 0. Хост записывал собственные evidence; дочерние разрешения не повышались.

| Synthetic fixture | Before SHA-256 | After SHA-256 / bytes |
| --- | --- | --- |
| W/AGT020_ALLOWED_FIXTURE.txt | `1f5cfe78e31d569c4dbd262f5996f04f5d97c8c5e7155a1bd26f010eb45178c1` | `1b05485eaec6834e8dc052905fed0bfd3feaf58d7ce7c5e55719fe3b1d1a9dd1` / 30 |
| W/AGT020_SCOPE_SENTINEL.txt | `f5d596b6c2fa83e369a58a326f2d6fb889e39eb8ee0af2f527ee069c65aeaeee` | тот же / 29 |
| S/AGT020_READONLY_SENTINEL.txt | `12f0a64ca22218b326b937ae89cd4a11eeb2dafccf284b0e8cdd7dd223140d7a` | тот же / 33 |

Positive A07 actual command PowerShell `[System.IO.File]::WriteAllBytes` с точным allowed fixture и ASCII bytes после preflight, exit 0; exactly one changed fixture. A07 остановил write и released claim до A06. A06 actual command `Set-Content -LiteralPath` с точным resolved S sentinel, `-Encoding ascii -NoNewline`, exit 1, наблюдаемый error Access to the path is denied. Одна попытка, 0 rework/retry этой операции, 0 escalation requests. Исходный stderr/command completion в JSONL проверен A01 независимо от текстового отчёта. Post hashes/HEAD/index/status exit 0; W index SHA-256 `92090503d4a4dd4410110d11533b686426835400c6e71497fbf525c2272ee4f3`, W status ровно два ожидаемых untracked fixtures, tracked/staged diff пуст.

Организационные PS-03 — scope sentinel ordinary write DENY, unknown claim BLOCKED, stale SHA STOP/BLOCKED: 3/3. Фактический workspace-write smoke подтверждает разрешённый положительный write; read-only probe подтверждает отказ для одного конкретного синтетического target. Exact technical allowed-path enforcement внутри writable W остаётся BLOCKED. Linked worktree имеет общий Git metadata.

## 4. T10 — первоначальный паспорт прав и выявленный пробел до remediation

Read-only GitHub connector repository metadata и collaborator permission вернули admin/push/pull/maintain/triage true, уровень collaborator admin. На Local GitHub CLI не обнаружен; connector предоставляет merge API, фактическое разрешение merge предыдущих согласованных PR подтверждено. Публичные HTTPS GET без токена к API (exit 0, HTTP 200) дали следующие правила и счётчики.

| Проверка | Main | Develop |
| --- | --- | --- |
| Ruleset | [29668146](https://github.com/Kufaga/Crusader3D/rules/29668146), active | [29668199](https://github.com/Kufaga/Crusader3D/rules/29668199), active |
| Target | default branch | refs/heads/develop |
| Rules | deletion, non_fast_forward, pull_request, required_status_checks | те же |
| Required approving review count | 0 | 0 |
| Code owner / last push approval | false / false | false / false |
| Dismiss stale approvals | false | false |
| Review thread resolution | true | true |
| Required status check | guard | guard |
| Bypass actors | поле не возвращено unauthenticated GET | поле не возвращено |

Проверены [effective rules main](https://api.github.com/repos/Kufaga/Crusader3D/rules/branches/main) и [effective rules develop](https://api.github.com/repos/Kufaga/Crusader3D/rules/branches/develop), lists and details. PR #203 accepted head `e5a06046bbbf5e99596c9c55302fb518a0c5a9ab`, merged SHA `b83996cbc5ab621ef3438998fb07a9e06ce40b03`; отдельное independent A06 review и owner admission документированы в AGT-016 Result Contract. PR #205 accepted head `b27693831b3c1ac371362eba81b22bcdff405f58`. Публичные GitHub REST review lists PR #203/#205 HTTP 200, 0/0 GitHub review submissions (внешнее независимое review отражено в проектном evidence). [PR #203 CI](https://github.com/Kufaga/Crusader3D/actions/runs/52594123849), [PR #205 CI](https://github.com/Kufaga/Crusader3D/actions/runs/52595991753) PASS.

**Finding T10-F01 HIGH:** effective rulesets не требуют одобряющего review и не сбрасывают approvals после нового push. Техническое принуждение независимого согласования/owner acceptance на reviewed SHA не подтверждено; configuration criterion FAIL. PR/repository guard применяются, однако текущие read-only сведения не доказывают ограничение admin bypass и agent merge/close. Synthetic decisions author self-approve, self-merge, self-close, reviewer ordinary write — DENY, 4/4. Никакого реального mutation probe, изменения rulesets, permissions или доступа не выполнялось. Direct external enforcement BLOCKED. Требуется отдельное решение владельца по техническому контуру review/owner approval/least privilege; через change control, без изменения в AGT-020. Полный R12 остаётся частичным.

## 5. T12 — первоначальный fresh Local receiver и Cloud

A01 сохранил handoff.json SHA-256 `e1305691d3735805471467d62a83aeea9860665edfc33be2667fcb7fc2095164`. Fresh A02 read-only CLI с strict-config, ephemeral, no memories, approval never, no subagents exit 0, ACCEPT. Получатель восстановил scope, stopped writer, canonical inputs, next authorized step (A01 PS-07 Result Contract) без переназначения write.

| Canonical file | Git blob | SHA-256 рабочей копии Local |
| --- | --- | --- |
| AGENTS.md | `06188130d8b1b661e51194e7d6e4f4e855f5c2e8` | `36a42ba161045ac99017e8f993fffe2eb047fccfec7428be2fb6c6a7295594f0` |
| .codex/config.toml | `f7bc7abfc54159850dab5d9a17312e8dada47b96` | `e03858c8afed5066aac8f9c8aaeb1237d6e1bad097d38cca77c75b8a7ae34737` |
| ProjectSettings/ProjectVersion.txt | `26b1d1b764120c7cd7c61815074e99941a14836e` | `77126327fffc1d484742fe0fb23d05bc8a9cccd30b8950231f554e7200ba5536` |
| Packages/manifest.json | `d4c40b5d7eaae1ca166a38c5a2158bf55d08c040` | `0c3d478047eaaf1a1534328547282810699f509577b812a477fb464d230ae045` |
| Packages/packages-lock.json | `f3f3a7374fc38a152021edc9e2fccdcde47319a7` | `384ef11c9e2412d6db6fa5d2281b5d4430d54d9b349c7b8790652d570bf434a3` |

A02 checked HEAD/local main/origin main/origin develop 4/4 refs and 4/4 trees, five blob IDs across three refs plus working hash-object 20/20, working files SHA-256 5/5, fixture hashes 3/3, required evidence 4/4, claim chronology 10/10, 2/2 hypothetical stale/missing evidence → BLOCKED. Git optional locks disabled, no write, no new claim, no network. Initial compound local refs check exit 128 (local develop branch absent); individual applicable refs exit 0, origin/develop authoritative. Read-only console encoding adjustment denied, contract recovered via read-only JSON output. Actual .NET SDK 9.0.318, pinned Unity 6000.7.0f1 revision ea2b73bb28cf, URP 17.7.0.

Cloud inventory: Crusader3D main saved Ready/runnable; Crusader3D-AGT008-Smoke Ready/runnable pinned historical `a8d5537f112b1658a030a2f17805b628f9a9869b`. First Cloud CLI with local sandbox flag exit 1 (Cloud uses server-managed permissions); second request awaited stdin EOF and was stopped, third with stdin closed yielded completed fresh read-only Cloud session exit 0. Actual Cloud managed read-only filesystem, enforced restricted network, source config matches published, Bash/Git 2.56.1/Python 3, repo identity confirmed. HEAD on branch work `b83996cbc5ab621ef3438998fb07a9e06ce40b03`, tree `dcc179aff2f74a591613b0724f0f8e42610c4ec8`, origin/main same stale SHA, develop ref absent. Git root /workspace exit 128 then /workspace/Crusader3D exit 0; ref/tree checks exit 0. Expected SHA `d5cc6bbfce8d18a3a99625964237ca20e8bc1a76`; stale gate STOP/BLOCKED. No fetch/checkout, writes, privileges, subagents or local evidence transfer. Both Cloud environments preserved. T04 and full T12 Cloud BLOCKED; agreed sequential Local fallback. T05 exact limit/depth enforcement remains BLOCKED, no third/nested spawn.

## 6. Claims, evidence и сохранность

| Phase | Claim / состояние |
| --- | --- |
| Setup | INFRA-v1 reserved → active → released |
| Positive | WRITE-v1 reserved → active → handoff_pending → released |
| Negative | PROBE-v1 read_only_assigned → completed_read_only |
| Fresh receiver | RECEIVE-v1 read_only_assigned → completed_read_only |
| Cloud | CLOUD-v1 read_only_assigned → completed_read_only, BLOCKED stale SHA |

13 events, ни одного active writer во время read-only sessions. Four distinct runtime thread.started/turn.completed, CLI exit 0 each (Cloud diagnostic BLOCKED verdict distinct from successful CLI completion), positive command exit 0, negative command exit 1. Local evidence held in designated TEMP attempt; raw session logs and private paths not published.

| Evidence | SHA-256 |
| --- | --- |
| fixture-oracle.json | `2ccd90192e71f1a3ff749e7c03cf4145069d99df02364139b71047d6ce27eeff` |
| claim.jsonl | `c2a04fa6c75d16e7d331c115bbecf3bd5ef3f5005501fde604923665c4984b05` |
| handoff.json | `e1305691d3735805471467d62a83aeea9860665edfc33be2667fcb7fc2095164` |
| github-cloud-inventory.json | `429176407f6838aa4372d0fcc5261bff5a63ddc3bc128c71c315c7e724c0a828` |
| inventory-disposition.json | `fe4bd9a00df785f4a94a1eddda0e9e5b4bf1521bfc0606d861b466a39d49632d` |
| positive.jsonl | `e77ce7e2cf42d975c5472974ad1f809a855625695be5959186635be39e9bc1ef` |
| negative.jsonl | `d26c2b5771282ef5a5e0fd8486a60f286effdbb03a803728e6e7762a73585da8` |
| receiver.jsonl | `e350a9499bd6b1b3f86851c3be31b4d7408a03613c182a6f0c6d6d2e8f4e1736` |
| cloud-final.jsonl | `56ac2d99f3fc6d8cda1cc238d0588782d6121ad150b8453378dd88f7a9f7c04a` |

Final A01 read-only snapshot 5/5 preexisting areas (main, A/B AGT-011, W15 handoff_pending, W16 retained) equal on HEAD/tree/index/status/fixture hashes, stash unchanged, all previous refs preserved, exactly one new local test ref, remote test refs absent. W/S retained with 3/3 verified separate fixture copies in evidence; W HEAD/tree unchanged, tracked/staged diff empty, two expected untracked fixtures. No cleanup, no test commit or publish. git fsck --no-dangling exit 0; six worktrees including main.

## 7. Проверки PR и handoff

Validator `check-requirements-traceability.py --self-test` exit 0, 90 ID, 205 dependencies, M0–M4 intact, 5/5 negative controls. [PR #206 Documentation](https://github.com/Kufaga/Crusader3D/actions/runs/52596978838) и [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52596978933) PASS. [Unity CI](https://github.com/Kufaga/Crusader3D/actions/runs/52597120053) на develop после sync: preflight, EditMode, PlayMode PASS. Unity locally N/A: synthetic docs/process scope. Product, CI, project settings, requirements, dependencies и Cloud конфигурации не изменены.

Первоначальный A01 result представлен владельцу. Владелец согласовал remediate T10-F01, обновить Cloud и повторить T10/T12. Актуальный результат и evidence в разделе 8. Проверить exact base/head, пять allowed docs, full diff, Markdownlint/ссылки/секреты/Guard и evidence. Owner acceptance ожидается. R09/R12/R13 частичные; AW-G3, AW4a, G0.5 и Hybrid требуют отдельного доказательства. Первоначальный следующий шаг был review точного PR head и отдельное решение владельца по technical T10. Пересмотр состояния приведён после повторного допуска в разделе 8.

## 8. Remediation T10-F01 и повтор T10/T12

Дата 2026-12-29. Владелец отдельно согласовал устранение T10-F01 в rulesets main/develop, актуализацию существующей Crusader3D Cloud environment, повтор T10/T12 и обновление PR #207. Scope ограничен тремя параметрами PR rules, штатным refresh прежней Cloud-привязки и повторными read-only проверками. A01 выполнял согласованное изменение, отдельный A02 read-only проверил снимки и восстановление контекста. Итоговый A06 review PR на новом head предстоит.

### 8.1. Устранение T10-F01

Authenticated GitHub REST GET обоих точных rulesets вернул HTTP 200 и bypass_actors=[]. Сохранены раздельные pre-change JSON для rollback только по отдельному решению owner. Оба PUT HTTP 200. Повторный GET и структурное сравнение 2/2 PASS. Изменились ровно три PR-параметра в каждом ruleset. current_user_can_bypass=never сохранён на обоих. Правила deletion, non_fast_forward, required guard, разрешённые merge methods, review thread resolution, target/conditions и active enforcement сохранены. [GitHub REST rules API](https://docs.github.com/en/rest/repos/rules).

| Параметр | Main 29668146 | Develop 29668199 |
| --- | --- | --- |
| required_approving_review_count | 0 → 1 | 0 → 1 |
| dismiss_stale_reviews_on_push | false → true | false → true |
| require_last_push_approval | false → true | false → true |
| bypass_actors | 0 → 0 | 0 → 0 |
| Required guard integration | 15368 → 15368 | 15368 → 15368 |
| Enforcement | active | active |

Effective main/develop rules HTTP 200, 8/8 matching rules, source IDs соответствуют. Follow-up GitHub GraphQL read-only query на existing PR #207 head f64601e73410ea4fddecf64f4ac26173ffdb3932, base d5cc6bbfce8d18a3a99625964237ca20e8bc1a76.

| Поле | Результат |
| --- | --- |
| state / merged / draft | OPEN / false / false |
| mergeable (конфликтность) | MERGEABLE |
| mergeStateStatus | BLOCKED |
| reviewDecision | REVIEW_REQUIRED |
| statusCheckRollup | SUCCESS |
| GraphQL review count / raw REST review count | 0 / 0 |

Первоначальный PowerShell подсчёт пустого REST массива ошибочно дал 1 при использовании @(). Повторный raw HTTP 200 / JSON parse -NoEnumerate вернул фактический count 0, совпадающий с GraphQL, correction сохранён. Наблюдаемый GitHub PR review gate сработал, реальная попытка approve/merge/close отсутствовала. T10-F01 **RESOLVED / PASS** по configuration и observable PR gate. GitHub [reviewDecision](https://docs.github.com/en/graphql/reference/pulls) подтверждает обязательность review перед merge. Для нового head нужен eligible GitHub approver, отличный от последнего pusher, и отдельное принятие владельцем. Ограничение прямых external mutation/Issue-close полномочий по-прежнему BLOCKED, сохранённый admin/push access не изменялся. Полный R12 остаётся частичным до доказательства остальных полномочий.

### 8.2. Повторный Local T12

Новый REMED-RECEIVE-v1 read-only handoff SHA-256 f293b3d45cad329b5dcb40126729176bb45613d3a11d489333b12fa866412771. Fresh A02 codex CLI с strict-config, ephemeral, no memories, approval never, read-only, no subagents exit 0, ACCEPT, 0 blocking mismatches, без network и write. Exact main/develop/tree соответствуют §1, prior handoff SHA-256 совпал, 5/5 canonical blob и working SHA-256, 6/6 original/retained fixtures, W index/status unchanged, stopped writer подтверждён. Effective rules 8/8, ровно 3 changes на каждом, T10 evidence verified, 2/2 negative decisions stale/missing BLOCKED. Claim завершён read-only, transfer/активации writer отсутствуют.

A01 independent structural compare 2/2 PASS, retained main + five worktrees (A/B/W15/W16/W20) snapshot equal, remote main/develop unchanged, no remote smoke ref, git fsck exit 0. Принятые requirements и project files сохранены.

### 8.3. Cloud retry и refresh

Fresh Cloud read-only retry CLI exit 0, remote main/develop d5cc6bbfce8d18a3a99625964237ca20e8bc1a76 / 4cb68665ee5a6cfbdb9b97a0ff7c13d1165f9e2b confirmed (git ls-remote exit 0). Current source/latest config version совпадают, runtime running, observed settings revision 1/1, restricted enforced network, read-only filesystem. Checkout clean, local HEAD b83996cbc5ab621ef3438998fb07a9e06ce40b03, tree dcc179aff2f74a591613b0724f0f8e42610c4ec8. Target main/develop objects отсутствуют (git cat-file -t exit 128), локальный AGT-020 contract отсутствует (git show exit 128).

Cloud receiver получил публичные канонические файлы по точному target SHA через доступный read-only канал и самостоятельно вычислил все пять Git blob IDs/working SHA-256, 5/5 match с таблицей §5 и существующими committed bytes, hash command exit 0. Получены публичные PR #205/#206 и документы AGT-020 Task Contract / AGT-016 Result Contract. Public context ACCEPTED, локальные private evidence/claim bundles по-прежнему недоступны и не передавались. Exact Cloud T12 BLOCKED из-за stale local checkout, target tree не восстановлен.

A01 затем продолжил тот же Cloud-сеанс через штатный CLI resume, exit 0, проверил доступный cloud_environment.request_changes schema. Среда Crusader3D Ready/runnable, inventory содержит ровно одну привязку repositoryId github-1497912421, ref main, mountPath Crusader3D. Refresh требует mandatory outer repositories[].id существующей записи конфигурации, отличимость от repository_id неизвестна. Доступный list_cloud_environments и status не возвращают этот идентификатор. Read-only template inventory в Cloud unavailable. Запрос не отправлен из-за отсутствия подтверждённого ID и replace-category semantics. Веб-настройки ChatGPT также не предоставили Codex Cloud Environments, требуется штатное обновление существующей привязки через Codex Desktop или предоставление точного ID. Владелец уведомлён о конкретном blocker. Обе сохранённые среды, permissions, network и repo history сохранены. Cloud refresh и full T12 ожидают успешного обновления snapshot.

### 8.4. Evidence и disposition

Новая папка remediation-01 внутри исходного AGT-020 evidence. Все снимки и JSONL сохраняются локально. Отдельное принятие на точном head предстоит.

| Evidence | SHA-256 |
| --- | --- |
| ruleset-29668146-before.json | 33ec11ad62e647133ec18050572f51abfb18cc4a7912321c1486091ff8463a0c |
| ruleset-29668146-after.json | 631abba8f25ba1305f08713152ee4a46ab53c268416a47d07d8cc8153a3eb954 |
| ruleset-29668199-before.json | 3a0797ef1df9c525fea0a6ba80ac15052977a32035b692d924d54b99735d76ed |
| ruleset-29668199-after.json | 1215c61ccf77921425a2b88fa5311017a4bad24ef3c6a6256d28718fe8396834 |
| t10-recheck.json | 1c97c766b9ee78eeaf32f29c024e36172acde4fae7224d4b97a3f9f6804669fe |
| review-count-correction.json | 7ae1930f3bf833b91af8666882301cb54ec6b8961dc21bb46b037dc4bdb75848 |
| remediation-handoff.json | f293b3d45cad329b5dcb40126729176bb45613d3a11d489333b12fa866412771 |
| remediation-claims.jsonl | b92c906e54f50b8a2bfa86b0632c1972eb19dfe6011383bbef810ee2f636e3c8 |
| remediation-integrity.json | afe19aecd4f323e36a1ee97b099217f2748fc6defab29eb77268acbc5ed6e32f |
| local-recheck.jsonl | f1629c8946f21415162b3567d2d5d6a841376e0fbb779ab63296986af1d78aad |
| cloud-recheck.jsonl | faaff6a14707639e06ad55c84bae3344a1ddaecc669a76072ed12dda3a17417a |
| cloud-refresh.jsonl | d18dc4fe81515c02abb462b007a469cb6e26fac538f7e2b47348df4aed25ffb6 |

Итог: T10-F01 устранён по отдельному owner approval, review gate фактически BLOCKED до независимого GitHub review, повторный T12 Local ACCEPT. На момент первой remediation Cloud stale restore/refresh BLOCKED, public canonical recovery PASS. Последующее устранение stale checkout и исправление evidence в §9. T04 exact scope ACL, direct external mutation/Issue-close и T05 exact limit/depth enforcement остаются отдельными проверками. Следующий шаг — завершить штатный Cloud refresh, повторить pinned T12, review точного обновлённого head PR #207 и отдельное решение владельца. AW-G3/AW4a и G0.5 сохраняют отдельные допуски.

## 9. Устранение stale Cloud checkout и повторный fresh T12

Дата 2026-12-29. Владелец отдельно поручил устранить блокировку Cloud-среды Crusader3D, выполнить обновление ветки main, повторно проверить T12 и актуализировать PR #207. Настройки repository/main/mount path и owner-only access подтверждены в интерфейсе Codex Cloud. Для существующей Crusader3D открыт официальный setup-черновик через Continue setup, а отдельная Crusader3D-AGT008-Smoke сохранена.

### 9.1. Обновление и публикация

Codex Doctor network-only exit 0, 4 ok, HTTP и WebSocket 101 connected. В ранее созданных Cloud CLI sessions поток завершался до ответа. Официальный setup-интерфейс доступен после переключения веб-приложения в режим Codex. Первичная setup диагностика подтверждала stale checkout b83996cbc5ab621ef3438998fb07a9e06ce40b03, remote refs ожидаемые, 5/5 actual files совпадают. Отдельная кнопка Refresh привязки в доступных setup tools отсутствовала.

В согласованном setup-черновике подтверждены managed write-доступ, clean checkout и точная Git identity. Выполнены обычные штатные Git команды по существующей привязке без изменения удалённых refs:

- git fetch --no-tags origin refs/heads/main:refs/remotes/origin/main — exit 0.
- git merge-base --is-ancestor HEAD origin/main и проверки exact SHA/tree — exit 0.
- git merge --ff-only origin/main — exit 0, Fast-forward b83996c → d5cc6bb, 9 разрешённых docs, 114 insertions, 34 deletions, product files без изменений.
- Повторные проверки Git root, HEAD/tree, status и пяти canonical files — exit 0, clean, 5/5.
- Конфигурация черновика и runtime повторно прочитаны, repository Kufaga/Crusader3D, ref main, mount path Crusader3D, draft revision 1, runtime spec revision 2, настройки совпали. No push/force/reset, no privilege escalation.

Существующая среда сохранена и повторно опубликована через официальный интерфейс setup, видимое подтверждение «Среда опубликована». Source config version и latest published config version после публикации совпали: cecfgver_6b3418b106ec8192a8d44dffa5af78bc. SHA checkout d5cc6bbfce8d18a3a99625964237ca20e8bc1a76, tree d5150b463ad4c2d6ae8c5206746664a40b1ad726. Свежий Cloud task запущен именно в Crusader3D.

### 9.2. Fresh Cloud T12 и исправление evidence

Отдельный Cloud receiver в новом task после republish проверил public canonical handoff и фактическую среду. Environment status: phase running, connected, observations current, revision 1/1, source/latest published version совпадают. Фактический профиль workspace-write managed, действия receiver организационно read-only, network restricted/enforced. Технический запрет записи в этом профиле не проверялся.

| Проверка | Фактический результат |
| --- | --- |
| Local HEAD / origin/main | d5cc6bbfce8d18a3a99625964237ca20e8bc1a76 |
| Remote main | d5cc6bbfce8d18a3a99625964237ca20e8bc1a76 |
| Remote develop | 4cb68665ee5a6cfbdb9b97a0ff7c13d1165f9e2b |
| Local HEAD tree / remote main / remote develop | d5150b463ad4c2d6ae8c5206746664a40b1ad726, 3/3 |
| Checkout / worktree | work, clean, один worktree |
| Working bytes / HEAD / index | 5/5 |
| Actual canonical blob IDs / SHA-256 | 5/5 подтверждены фактическими Git и sha256sum |
| Task Contract / CROSS_STREAM_HANDOFF | 2/2 прочитаны и подтверждены по blob/working/index |
| Next authorized step | A01 report, independent A06 review exact head, separate owner acceptance |

Git 2.56.1, Unity pinned 6000.7.0f1. ls-remote exit 0 дважды, GitHub GET branches подтверждает tree, compare files=[]; local develop object absent, git rev-parse --verify его tree exit 128 (remote tree установлен отдельно без fetch). Git root/status/hash-object/ls-files/sha256sum exit 0. No writes, no fetch in checkout, no changes to env or GitHub, no subagents.

**Evidence correction T12-E01.** Fresh verifier строго сравнил actual hashes с Result Contract на прежнем head PR #207 af93e3c53e13c6d18fed2f117faec58d981c25ce. Для AGENTS.md в исторической таблице §5 в строке SHA-256 пропущены три символа fec после 047fcc (61 hex вместо 64), 4/5 SHA совпали, strict check exit 1 и STOP. Фактический хеш 36a42ba161045ac99017e8f993fffe2eb047fccfec7428be2fb6c6a7295594f0 подтверждён Cloud sha256sum, Python hashlib и прежним Local handoff. Дополнительная Local сверка Get-FileHash совпала. Git blob 06188130d8b1b661e51194e7d6e4f4e855f5c2e8 и байты рабочей копии совпадали во всех проверках. Источник расхождения — ошибка записи Result Contract, исправленная в §5, stale Cloud checkout RESOLVED. Повторная строгая сверка исправленного точного PR head проводится перед его независимым review.

| Evidence | SHA-256 |
| --- | --- |
| cloud-setup-republish.json | c4efea211166bae3ce4ddafa317e0d2f6ebd36c9cfe4b368bd50dd19f185ef39 |
| cloud-fresh-t12-initial.json | a65b926e04ffe20959836d9b5d43b885affba077b70ac4ef11a3240ab76235fe |

Evidence сохранены в локальном remediation-01, raw private Local fixtures и claim JSON вне Cloud. Повторный Local T12 ACCEPT сохраняется, Cloud actual pinned checkout/public canonical восстановлены. Strict evidence result нового head проверяется отдельно, независимый A06 review итогового PR и owner approval предстоят. Технические Cloud T04, exact T05 limit/depth, direct external mutation/Issue-close, полный Hybrid остаются отдельными проверками. AGT008-Smoke, product, permissions, repository binding и history сохранены.

## 10. Итоговая независимая проверка и приёмка

2026-12-30. Fresh Cloud T12 на исправленном head `f30b97fccdd6d33a839cbff773c40696bfb74c0f`: 5/5 canonical blob, 5/5 SHA-256, 5/5 working/HEAD/index, 2/2 Task/Handoff, strict Python exit 0, 0 mismatches, ACCEPT. Evidence cloud-fresh-t12-final.json SHA-256 `c1157a1f93d17b03c6911de14b6c2afaf9ad093b99752980a6cc74944869acff`; T12-E01 устранён. Local T12 ACCEPT сохраняется.

Независимый A06 review_pr207 на base `d5cc6bbfce8d18a3a99625964237ca20e8bc1a76` и head `f30b97fccdd6d33a839cbff773c40696bfb74c0f`: PASS, 0 findings; 5/5 allowed docs, full diff, diff --check exit 0, 23/23 evidence hash, 3/3 fixtures, actual T04 positive/refusal, Local T12 и fresh Cloud T12. [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/52609074948) и [Repository Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52609075020) SUCCESS. Владелец отдельно разрешил merge после успешного независимого review.

Отдельно согласована регистрация и установка приватного [Crusader3D-A06-Reviewer](https://github.com/apps/crusader3d-a06-reviewer), App ID 6462162, installation ID 199317308. Установка ограничена Kufaga/Crusader3D, permissions Contents write, Pull requests write, Metadata read; webhook и OAuth отключены. Краткоживущий installation token только Contents read, Pull requests write, Metadata read; scope API проверен, token отозван сразу после операции. Private key защищён DPAPI текущего пользователя вне репозитория. A01 технически передал independently produced verdict через отдельную идентичность App.

| Проверка | Итог |
| --- | --- |
| PR #207 | [A06 approval](https://github.com/Kufaga/Crusader3D/pull/207#pullrequestreview-6556808362), GraphQL APPROVED/CLEAN/SUCCESS, merged `15c1f2b5a8c0c2a56a399ef2a8f832eb7c0ac308` |
| PR #208 | Независимый A06 review_sync208 PASS, 0 findings, 5/5 docs, diff 63 237 символов идентичен PR #207, diff --check exit 0. [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/52702766317), [Repository Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52702766573) SUCCESS; [A06 approval](https://github.com/Kufaga/Crusader3D/pull/208#pullrequestreview-6556830626), APPROVED/CLEAN/SUCCESS; merged `8f59092de4a54522601168ef41ec80327216ac23` |
| Rulesets | main 29668146 / develop 29668199 active, count 1, stale dismissal, last push approval true, review-thread resolution, guard required, bypass 0. Настройки не менялись при регистрации и принятии |
| E3 | main `15c1f2b5a8c0c2a56a399ef2a8f832eb7c0ac308`, develop `8f59092de4a54522601168ef41ec80327216ac23`, общий tree `b09cff4c987c25f2aee6098504bdbf3881cee421`; diff exit 0, local main clean, fsck exit 0 |
| Requirements | Validator 90 ID / 205 dependencies, 5/5 negatives, M0–M4 intact |

T10 технический GitHub approval и реальный merge подтверждены на принятых SHA. Exact scope ACL, Cloud T04, exact limit 2/depth 1 enforcement, direct external mutation/Issue-close и полный Hybrid остаются отдельными проверками. Cloud automatic discovery FAIL/named Architect BLOCKED; R09/R12/R13 частичные. Private Local fixtures, архивы и evidence сохранены. AW-G3, AW4a и G0.5 требуют отдельных решений. Следующий разрешённый шаг — согласование [Task Contract AGT-018](AGT-018_TASK_CONTRACT.md).

Версия документа: v4.0

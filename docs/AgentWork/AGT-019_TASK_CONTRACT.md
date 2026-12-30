# Task Contract AGT-019 — подтверждение Unity CI и фактических test counts

Дата 2026-12-30. Проект на согласование. Основание: [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md#8-приёмка-тесты-и-пилоты), [чек-лист](AGENT_READINESS_CHECKLIST.md), [качество](../09_TESTING_AND_QUALITY.md), [CI/CD](../11_CI_CD.md), [паспорт сред](ENVIRONMENT_SETUP.md), [Task and Branch Coordination](../ProjectManagement/TASK_AND_BRANCH_COORDINATION.md), [CR3D-009 #10](https://github.com/Kufaga/Crusader3D/issues/10), [AGT-018](AGT-018_RESULT_CONTRACT.md), [unity-validation](../../.agents/skills/unity-validation/SKILL.md).

## 1. Назначение, ответственные и результат

| Поле | Предложение |
| --- | --- |
| ID / gate | AGT-019, AW3, T08 и применимая часть R11; вход для AW-G3 |
| Stream | S5 Governance & Infrastructure, AgentWork |
| Ведущая роль | A05 QA, A07 DevOps для проверки CI/паспорта, A01 Coordinator фиксирует scope, claim и owner decision |
| Исполнитель | A05, один writer исключительно для временной области evidence и Result Contract docs PR; A07 отдельно read-only проверяет workflow, logs, artifacts и source SHA |
| Reviewer итогового PR | A06 независимый read-only на точном head; eligible GitHub approval через согласованный Crusader3D-A06-Reviewer по независимому verdict |
| Принимающая сторона | Владелец; A01/A05 для AW-G3 и последующего AW4a |
| Оценка | 4–8 часов, лимит 12 часов, до 3 rework; календарный срок TBD |
| Режим | Local read-only preflight и штатный CI на применимом pinned SHA, единственный writer для evidence/docs, последовательный маршрут. Local Editor только после отдельного подтверждения лицензии и прав |

Цель — подтвердить фактическую применимость принятого Unity CI CR3D-009, актуальный Unity проект и CI triggers, preflight, реальные EditMode/PlayMode tests с ненулевым числом и проверяемые результаты, логи и artifacts на синхронизированной базе. Повторно использовать принятый setup PR #44; scope AGT-019 ограничен проверкой и документацией. Входные ограничения AGT-018-F01/R10, Unity Local license UNKNOWN, AW-G3, G0.5 и Hybrid сохраняют отдельные критерии.

## 2. Definition of Ready

| Условие | Статус / evidence |
| --- | --- |
| G0 / AW-G2 / AGT-006 | PASS: организационные карточки M0.5 6/6 приняты, AGENTS.md через PR #171, AW3 entry PR #173 |
| CR3D-006 / 008 / 009 | PASS: [Issue #7](https://github.com/Kufaga/Crusader3D/issues/7), [Issue #9](https://github.com/Kufaga/Crusader3D/issues/9) и [Issue #10](https://github.com/Kufaga/Crusader3D/issues/10) closed/completed; [PR #44](https://github.com/Kufaga/Crusader3D/pull/44) merged `5deedd7673224e77e0d40d0c7f0811a6a8bda4b3`, ancestor обеих актуальных веток exit 0. [Исторический Unity CI](https://github.com/Kufaga/Crusader3D/actions/runs/50260305091) 1/1 + 1/1 |
| AGT-007–011/015/016/020 | ACCEPTED/CLOSED в согласованном объёме. AGT-007 подтвердил CI fallback при Local license UNKNOWN |
| AGT-018 | PASS: ACCEPTED/CLOSED, [PR #211](https://github.com/Kufaga/Crusader3D/pull/211) и [PR #212](https://github.com/Kufaga/Crusader3D/pull/212) merged; independent A06, eligible approval counted. T06 PASS, T07/R10 partial и AGT-018-F01 согласованы владельцем |
| E3 | PASS: main `93db05af62276cc4862a2d36b85776550f1d83ef`, develop `2771371d3b43369ceec382c3e56b34e692e8e53f`, общий tree `ef466aa9de26984f5746bf8778a820d640e0a475`; local main clean, diff/fsck exit 0. Повторить после принятия контракта |
| Unity inputs | PASS: `ProjectSettings/ProjectVersion.txt` 6000.7.0f1 (ea2b73bb28cf), URP 17.7.0, Test Framework 1.9.0. `node .github/scripts/check-unity-project.mjs` exit 0; Assets/Packages/ProjectSettings, workflow/scripts между ветками идентичны; 6 EditMode и 1 PlayMode test definitions |
| CI evidence / access | PASS для подготовки: exact current develop `2771371d3b43369ceec382c3e56b34e692e8e53f`, [Unity CI 52708141796](https://github.com/Kufaga/Crusader3D/actions/runs/52708141796) push SUCCESS, preflight job 163123487116, EditMode [163123595556](https://github.com/Kufaga/Crusader3D/actions/runs/52708141796/job/163123595556) 6/6 и PlayMode [163123595707](https://github.com/Kufaga/Crusader3D/actions/runs/52708141796/job/163123595707) 1/1, actual runner exit 0 both. Artifact IDs 18222009830 / 18223431057, expires 2027-01-06, metadata/logs доступны. Предыдущий [Unity CI 52704365137](https://github.com/Kufaga/Crusader3D/actions/runs/52704365137) также 6/6 и 1/1; XML audit и новый applicable SHA — после допуска |
| Rulesets / approval | Main/develop active, guard required, count 1, stale dismissal/last-push true, bypass 0; фактический отдельный A06 App approval учтён на PR #211/#212 |
| Requirements / scope | PASS: validator 90 ID, 205 dependencies, 5/5 negative controls, protected M0–M4 intact; proposed paths/claim/budget ниже |
| Назначения, полномочия, ресурсы | Предложены. До write подтвердить CI run/log/artifact access, назначение A05/A07/A06, квоты и бюджет, безопасный evidence scope, claim |
| Допуск AGT-019 | Ожидается принятие этого контракта, merge/sync, свежая E3/DoR и отдельное разрешение реализации |

DoR подготовки проекта контракта PASS. Реализация BLOCKED до отдельного принятия этого контракта, merge/sync, свежей E3/DoR, фиксации claim и owner authorization. Unity execution в рамках подготовки новой задачи не запускалась.

## 3. Scope, claim, allowed paths

| Поле | План |
| --- | --- |
| Base / SHA | Принятый main после отдельного согласования Task Contract и sync develop. Pin полного SHA/tree обоих refs, CI run head/develop SHA и Git blobs применимых project/workflow/test inputs |
| Ветка PR / target | `codex/agt-019-unity-ci-evidence` → main, только документация результата |
| Local evidence | Уникальная новая TEMP область `Crusader3D-AGT019-<base>-<attempt>`; при необходимости один новый test checkout от pinned SHA для синтетических XML fixtures или isolated preflight. Evidence вне Git, без Unity caches |
| Claim | A01 фиксирует одного A05 writer, отдельно A07 и A06 read-only; active writer отсутствует при review |
| CI | Повторно использовать актуальный штатный Unity CI push на exact synchronized develop (подтвердить общий tree с main). Если отсутствует применимый run или он устарел, допускается штатный `workflow_dispatch` на согласованном точном ref после проверки доступной квоты и явного допуска в рамках принятой задачи; pin actual run SHA, при drift STOP/BLOCKED. Не создавать продуктовые изменения ради trigger |
| Evidence | Actions run/job IDs, event/head SHA, workflow/test/version/package blobs, runner Unity version, preflight/activation step status, real test commands/exit/counts, artifacts IDs, retention, XML summary/hash, safe log excerpts, checker controls и limitations |
| Fallback / rollback | При stale SHA, отсутствии лицензии/runner или required run/XML/log/artifact, неизвестном claim, unexpected write, secrets/provenance mismatch — STOP/BLOCKED. Сохранить уникальное evidence, не раскрывать credentials; новый run или переназначение только согласно принятым scope, лимитам и owner decision |

Allowed paths будущего PR:

- `docs/AgentWork/AGT-019_RESULT_CONTRACT.md`.
- При необходимости ссылки/evidence в `docs/00_INDEX.md`, `docs/AgentWork/AGENT_READINESS_CHECKLIST.md`, `docs/AgentWork/AW3_ENTRY_READINESS_REPORT.md`, `docs/AgentWork/ENVIRONMENT_SETUP.md`.

В рамках AGT-019 не изменять Assets, Packages, ProjectSettings, tests, workflows/scripts, secrets, permissions, rulesets, AGENTS, требования, protected refs, прежние worktrees/архивы или Cloud environment. При подтверждённом дефекте checker/CI, невалидной лицензии или необходимости изменения CI/required checks — finding и отдельный change control (CR3D-089). Windows build, физический Local Editor import и release criteria в отдельных CR3D и gates. Локальная неподтверждённая лицензия допускает проверенный CI fallback; нельзя копировать Unity activation files или cache. Artifact archive допускается только во временной разрешённой области и обрабатывается read-only, с проверкой путей и выборочным извлечением test-result XML. Сырые секреты, личные данные, кэши, сторонние ресурсы и архивы не публикуются.

## 4. Проверки реализации

| ID | Проверка | Критерий PASS / evidence |
| --- | --- | --- |
| UC-01 | Pinned baseline и historical acceptance | Exact root/remote, refs/tree, clean, claim, CR3D-006/008/009 accepted, PR #44 ancestry обеих веток; сравнить Assets/Packages/ProjectSettings, `ProjectVersion.txt`, package lock, workflow, тесты и checker blobs. Preflight `node .github/scripts/check-unity-project.mjs` exit 0 |
| UC-02 | Triggers и CI license/runner | Сверить actual workflow: path-filter PR для Assets/Packages/ProjectSettings/workflow/scripts, push develop, workflow_dispatch; ordinary docs-only PR и main push N/A для Unity по paths. Подтвердить применимый run event/head, actual preflight project и activation steps SUCCESS, GameCI v4.4.0, pinned Editor 6000.7.0f1, разрешённый runner и read-only checkout. Значения activation secrets не читать |
| UC-03 | T08 EditMode/PlayMode actual tests | Оба jobs завершены SUCCESS, шаги Unity test runner и Require nonzero passing test count выполнены на точном develop SHA с общим main tree. Фактические exit codes, test counts total/passed/failed/skipped из logs/XML; >0 и passed=total, failed/skipped=0, baseline 6/6 и 1/1; изменение counts расследовать по source, без фиктивного PASS |
| UC-04 | XML/artifact evidence | По обоим modes actual upload success, distinct artifacts named с pinned SHA, IDs, 7-day retention/expiry, `results.xml` ровно один в каждом артефакте, XML well-formed и root `test-run`, independently parse безопасным parser без DTD/external resources, сверить totals/status/cases с CI checker/logs. SHA-256 XML и минимальные безопасные evidence; если artifact expired/missing, BLOCKED до применимого свежего run |
| UC-05 | Bounded checker controls / applicability | В новой TEMP области synthetic XML positive 1/1 и negative zero/failed/skipped/missing/multiple; `node .github/scripts/check-unity-test-results.mjs` ожидаемые exit 0/1, фактические output/counts, fixture hashes и cleanup. Эти controls проверяют gate checker. Исторический code PR #50 и текущий docs-only PR/sync подтверждают triggers; direct product change не требуется |
| UC-06 | Result Contract / handoff | Allowed diff, validator 90/205 и 5/5 negatives, exact evidence/log links, actual test commands/versions/exit/counts, ограничения, сохранность refs/archives/index. Независимый A07 read-only evidence review, A06 review итогового exact head и обязательный GitHub approval, отдельное принятие владельцем |

## 5. Handoff и критерии приёмки

Result Contract включает UC-01–06, exact commit SHA, CI run/job/artifact IDs, Editor/runner/package versions, actual EditMode/PlayMode counts, XML hashes и applicable trigger evidence, отдельно отмеченные gaps/limitations. При невозможности обязательной проверки — BLOCKED, при фактической ошибке — FAIL и отдельное решение о rework. Synthetic checker controls и Unity preflight не заменяют фактический EditMode/PlayMode run. R11/T08 можно предъявить в подтверждённом CI объёме; полный Local/Hybrid, Windows build, R10, AW-G3 и G0.5 требуют собственных evidence и отдельных решений. После merge/sync контракта повторить DoR и отдельно допустить реализацию.

Версия документа: v1.0

# Task Contract AGT-018 — подтверждение охвата Documentation CI и Repository Guard

Дата 2026-12-30. Проект на согласование. [План AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md#8-приёмка-тесты-и-пилоты), [чек-лист](AGENT_READINESS_CHECKLIST.md), [GitHub workflow](../10_GITHUB_WORKFLOW.md), [качество](../09_TESTING_AND_QUALITY.md), [Task and Branch Coordination](../ProjectManagement/TASK_AND_BRANCH_COORDINATION.md), [CR3D-008](https://github.com/Kufaga/Crusader3D/issues/9), [PR #118](https://github.com/Kufaga/Crusader3D/pull/118), [AGT-020](AGT-020_RESULT_CONTRACT.md).

## 1. Назначение, ответственные и результат

| Поле | Предложение |
| --- | --- |
| ID / tracking | AGT-018, AW3, T06, частичный R10, применимый Guard evidence T07 |
| Stream | S5 Governance & Infrastructure, AgentWork |
| Ведущие роли | A07 DevOps, A05 QA; A01 Coordinator фиксирует scope, claim, owner и доказательства |
| Исполнитель | A07 один writer только для нового synthetic test worktree/evidence и docs PR. A05 проверяет CI counts и отрицательные fixtures read-only |
| Reviewer итогового PR | A06 независимый read-only на точном head; отдельный GitHub approval через согласованный Crusader3D-A06-Reviewer по независимому verdict |
| Принимающая сторона | Владелец; A01/A07 для AGT-019 и AW-G3 |
| Оценка | 4–8 часов, лимит 12 часов, до 3 rework; календарный срок TBD |
| Режим | Local/CI, один writer, последовательный read-only маршрут; Cloud только при подтверждённой применимости |

Цель — подтвердить на актуальном согласованном SHA устранение прежнего нулевого охвата Markdownlint из PR #117, принятого исправления PR #118, соответствие main/develop и актуальную работу Markdownlint, относительных ссылок, secret scanner и Repository Guard. Отдельно зафиксировать применимость CI, actual check counts, отрицательную synthetic Markdown fixture и оставшийся R10/T07. CR3D-008 закрыта, PR #118 повторно используется без переоткрытия задачи или повторной реализации.

## 2. Definition of Ready

| Условие | Статус / evidence |
| --- | --- |
| G0 / AW-G2 / AGT-006 | PASS: организационные карточки M0.5 6/6 приняты, AGENTS.md через PR #171, AW3 entry PR #173 |
| CR3D-008 / PR #118 | PASS: Issue #9 closed, PR #118 merged 80d3c8cb339bdb1bb8c064ba219bb26e54413b65; ancestor обеих актуальных веток exit 0. [Исторический положительный/отрицательный Markdownlint](https://github.com/Kufaga/Crusader3D/actions/runs/50542465291/job/155953159560) 30/30 и 31/31, MD001 обнаружена |
| AGT-007–011/015/016 | ACCEPTED/CLOSED в согласованном объёме. Архивы прежних тестов retained |
| AGT-020 | PASS: ACCEPTED/CLOSED, PR #207/#208; independent A06 PASS, eligible GitHub App approval counted, Cloud public canonical T12 ACCEPT. [Result Contract](AGT-020_RESULT_CONTRACT.md) |
| E3 | PASS после sync: main `15c1f2b5a8c0c2a56a399ef2a8f832eb7c0ac308`, develop `8f59092de4a54522601168ef41ec80327216ac23`, общий tree `b09cff4c987c25f2aee6098504bdbf3881cee421`; local main clean, diff exit 0, fsck exit 0 |
| CI inputs | PASS для подготовки: CI paths main/develop identical, PR #118 ancestor обеих веток; PR #207 Documentation CI 89/89 positive, 90/90 negative MD001, links 89/0, secret scan и Guard PASS; PR #208 Documentation CI/Guard SUCCESS. Точные актуальные counts повторить после допуска |
| Rulesets / approval | PASS: main/develop active, guard required, count 1, stale dismissal и last-push true, bypass 0; отдельный A06 App approval учтён на PR #207/#208. [Workflow](../10_GITHUB_WORKFLOW.md) |
| Требования | PASS на прочитанной базе: validator 90 ID, 205 dependencies, 5/5 negative controls, protected M0–M4 intact |
| Назначения, scope, claim, budget | Предложены. До write подтвердить фактические права, назначение writer/reviewer, лимиты и безопасные test fixtures, доступ к CI logs |
| Допуск AGT-018 | Ожидается принятие контракта, merge/sync, свежая E3/DoR и отдельное разрешение реализации |

DoR для подготовки проекта контракта PASS. Реализация BLOCKED до отдельного принятия этого контракта, merge/sync, свежей E3/DoR, фиксации claim и разрешения реализации владельцем.

## 3. Scope, claim, allowed paths

| Поле | План |
| --- | --- |
| Base / SHA | Принятый main после отдельного согласования Task Contract и sync develop. Pin полного SHA/tree, ref и CI run head |
| Ветка PR / target | codex/agt-018-docs-ci-coverage → main, только документация результата |
| Локальная test область | При необходимости один новый test worktree от pinned base, local test ref codex/agt-018-smoke-ATTEMPT-ID, отдельный уникальный TEMP каталог, без публикации |
| Claim | A01 фиксирует единственный writer для разрешённой синтетической проверки, отдельно A05/A06 read-only; active writer отсутствует при review |
| Evidence | Actual CI run/job IDs, event/head SHA, workflow/script blobs, перечень Markdown, counts, positive/negative exit codes, hashes, guard rules, fixture disposition, links/secrets/CI logs |
| Fallback / rollback | При stale SHA, отсутствии безопасного инструмента/CI log, неизвестном claim, scope mismatch или unexpected write STOP/BLOCKED, сохранить evidence и работу. При отсутствии актуального run использовать действующий штатный CI на отдельно разрешённом PR с точным pinned source или зафиксировать BLOCKED |

Allowed paths будущего PR:

- `docs/AgentWork/AGT-018_RESULT_CONTRACT.md`.
- При необходимости ссылки/evidence в `docs/00_INDEX.md`, `docs/AgentWork/AGENT_READINESS_CHECKLIST.md`, `docs/AgentWork/AW3_ENTRY_READINESS_REPORT.md`, `docs/AgentWork/ENVIRONMENT_SETUP.md`.

Штатная CI проверка PR #118 уже содержит временный nested Markdown fixture с MD001 и отдельным индексом. При необходимости локального воспроизведения использовать исключительно новую test area и новый синтетический fixture, без записи в основной checkout и архивы A/B/W15/W16/W20. Контролируемый broken relative link может быть проверен только на synthetic doc в разрешённой new test area. Guard negative controls использовать как синтетические пути в stdin, без создания запрещённых файлов. Secret scanner проверять по actual CI result, без создания секретов, имитации действующего токена или публикации fixture.

Не изменять workflows/scripts, rulesets, permissions, доверенность, CI конфигурацию, требования, продукт, main/develop напрямую, архивы, AGENTS.md или Cloud environment. При подтверждённом дефекте теста, недостающем required check или необходимости изменения CI зафиксировать finding и отдельное change control. Расширение required checks относится к CR3D-089. Unity tests/build относятся к AGT-019 и отдельным проверкам, текущий scope docs/process.

## 4. Проверки реализации

| ID | Проверка | Критерий PASS / evidence |
| --- | --- | --- |
| DC-01 | Preflight, historical baseline | Full SHA/tree/root/remote, clean, PR #118 accepted ancestry на обеих ветках, CR3D-008 accepted, сравнение CI workflow/scripts/config blobs и фактического inventory. Подтвердить точные current run events/head, актуальность/права, claim |
| DC-02 | T06 Markdownlint coverage | На точном SHA actual CI job .github/scripts/check-markdown.sh --self-test. Независимый tracked Markdown count N через git ls-files case-insensitive md/markdown, CLI actual N/N > 0, exit 0, no errors. Built-in nested synthetic fixture N+1/N+1, ровно ожидаемая MD001, lint exit 1 и финальный job success. Сверить temporary index isolation и cleanup собственного fixture |
| DC-03 | Relative links | Actual job check-relative-links.mjs exit 0, count и 0 broken, pinned SHA. При разрешённой new test area safe synthetic broken relative link, expected checker exit 1 без публикации, disposition. Если применимый coverage scope отличается от Markdownlint, фиксировать конкретное ограничение, не утверждать равенство без evidence |
| DC-04 | Secrets / Repository Guard | Actual Documentation CI secret scan success и Guard success на pinned SHA, проверить workflow permissions read-only/persist-credentials false и отсутствие artifacts/secret values. Guard штатные 4 forbidden synthetic paths rejected, allowed meta path accepted, tracked scan, ignore/LFS checks. Отдельно фактический required guard / approvals ruleset read-only и применимость remaining checks |
| DC-05 | CI контур и актуальность | Source main/develop common tree, workflow file hashes, фактические run IDs/head/event, jobs/steps/log lines/counts, отсечка stale/success of skipped. Проверить применимость docs-only; Unity locally N/A, отдельный AGT-019. T07 external technical guard/protection проверять только безопасными read-only evidence, никакого protected direct push |
| DC-06 | Result Contract / handoff | Allowed diff, validator 90/205 и 5/5 negatives, evidence и SHA, фактические команды/exit/counts, ограничения, сохранность main/develop/archives/index, no remote test fixture. Документальный PR, независимый A06 review точного head и GitHub approval, отдельное принятие владельцем |

## 5. Handoff и допуск

Result Contract включает DC-01–06, exact commit SHA, CI run/job IDs и логи, положительные/отрицательные actual counts, статус PR #118 reuse и sync develop, полномочия, scope и remaining R10/T07 evidence. Не объявлять весь R10/R11 или AW-G3 пройденным без соответствующих проверок. После merge/sync этого контракта повторить DoR и отдельно допустить реализацию. Evidence и synthetic negative controls хранить в разрешённой области.

Версия документа: v1.0

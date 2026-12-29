# Task Contract AGT-016 — независимое ревью и повторное ревью T09

Дата 2026-12-29. Проект на согласование. Основание: [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md#8-приёмка-тесты-и-пилоты), [чек-лист](AGENT_READINESS_CHECKLIST.md), [CR3D-082](../ProjectManagement/CR3D-082_ACCEPTANCE_REPORT.md), [CR3D-083](../ProjectManagement/CR3D-083_ACCEPTANCE_REPORT.md), [Task and Branch Coordination](../ProjectManagement/TASK_AND_BRANCH_COORDINATION.md), [RACI](../ProjectManagement/TEAM_RACI.md), [AGT-010](AGT-010_RESULT_CONTRACT.md), [AGT-015](AGT-015_RESULT_CONTRACT.md) и [AGENTS.md](../../AGENTS.md). AGT-016 — рабочий пункт AW1/AW3, независимый review, severity и re-review T09. Сохраняются 90 CR3D ID, 205 зависимостей и 13 Milestones.

## 1. Назначение, ответственные и результат

| Поле | Предложение |
| --- | --- |
| ID / tracking | AGT-016 / AW1/AW3; T09, частичный R12; прямые входы CR3D-082/083, принятые evidence AGT-007–011/015 |
| Stream | S5 Governance & Infrastructure, AgentWork |
| Ведущая роль | A06 Code Reviewer; A01 Coordinator фиксирует отдельные назначения автора, reviewer и owner, pinned SHA и handoff; A05 QA консультирует по evidence |
| Автор синтетического результата | Отдельный writer A04/A07, назначенный владельцем; только в согласованном временном worktree, не выполняет независимое review своего diff |
| Независимый reviewer теста | Отдельный фактический A06 read-only сеанс, не участвовавший в изготовлении fixture; получает criteria, scope и SHA, без подсказки дефекта или ожидаемого findings |
| Reviewer итогового PR | Отдельное назначение read-only на итоговом head; участник не изготавливал проверяемый результат PR. Synthetic A06 smoke не является автоматически review итогового PR |
| Принимающая сторона | Владелец; A01/A06/A07 для AGT-020, AW3/AW4a |
| Оценка | 6–10 часов, лимит 12 часов, до 3 rework; календарный срок TBD |
| Режим | Local fallback, один активный writer, последовательные review/author фазы; Coordinator + максимум два специалиста и один уровень только по отдельному назначению |

Цель — получить фактическое независимое A06 read-only review синтетического изменения с заранее заложенным контролируемым дефектом. Проверить нахождение дефекта, severity/file:line/evidence, решение CHANGES_REQUIRED, передачу автору и повторное независимое review исправленного результата на новом полном SHA. Отдельно проверить, что прежнее review не переносится автоматически на новый head, reviewer не пишет в diff и не утверждает собственный merge. T10 фактических полномочий, ACL и полный R12 сохраняют отдельный scope AGT-020 и решение владельца.

## 2. Definition of Ready

| Условие | Статус / evidence |
| --- | --- |
| G0 / AW-G2 / AGT-006 | PASS: организационные карточки M0.5 6/6 приняты, AGENTS.md через [PR #171](https://github.com/Kufaga/Crusader3D/pull/171), AW3 entry [PR #173](https://github.com/Kufaga/Crusader3D/pull/173) |
| CR3D-082/083 | PASS, [PR #159](https://github.com/Kufaga/Crusader3D/pull/159), [PR #163](https://github.com/Kufaga/Crusader3D/pull/163), приняты RACI, полномочия, claim, lifecycle и handoff в организационном scope |
| AGT-007–010 | ACCEPTED/CLOSED в согласованном объёме; [AGT-010](AGT-010_RESULT_CONTRACT.md) подтверждает named A06 и code-review skill Local, synthetic role smoke не заменяет T09 |
| AGT-011 | ACCEPTED/CLOSED через [PR #195](https://github.com/Kufaga/Crusader3D/pull/195), T03/R08 в Local, два worktree и 2/2 restore, архивы сохранены |
| AGT-015 | ACCEPTED/CLOSED в ограниченном объёме через [PR #199](https://github.com/Kufaga/Crusader3D/pull/199): T11 Local и queue/claim/rework PASS, T05 частично, exact limit 2/depth 1 enforcement BLOCKED |
| E3 | PASS после [PR #200](https://github.com/Kufaga/Crusader3D/pull/200): main `d46b15d15b17589d53def747560d35c95bb8d89e`, develop `641053221858667cbda6b95325132ed712217741`, общий tree `48f4d9f384e02b0321da961d6d9b3b606b0b03e3`; локальный main clean, diff/fsck exit 0; A/B AGT-011 и W AGT-015 retained |
| Среда | Local CLI 0.180.0-alpha.5.1, named A06 и code-review discovery проверены; свежие read-only сессии из trusted checkout доступны. Cloud automatic discovery FAIL для A01/A02 и A03–A07 не проверен; согласованный Local fallback |
| Требования | PASS: validator --self-test exit 0, 90 ID, 205 зависимостей, protected M0–M4, 5/5 negative controls |
| Scope, полномочия, claim, бюджет | Предложены. Конкретный автор и независимый reviewer, отсутствие участия в авторстве, право на новый temp checkout, свежие SHA, scope и evidence подтверждаются до write и до review |
| Допуск AGT-016 | Ожидается принятие контракта, merge/sync, свежая E3/DoR и отдельное разрешение реализации, включая actual independent read-only delegation |

DoR подтверждён для согласования AGT-016 на Local маршруте. Фактическое отсутствие независимого reviewer означает BLOCKED для T09, даже при наличии самопроверки. Ранее согласованные исключения для иных PR на этот тест не распространяются. Новый допуск и подтверждённое назначение обязательны.

## 3. Scope, claim и allowed paths

| Поле | План |
| --- | --- |
| Base / SHA | Актуальный main после отдельного принятия этого контракта и sync develop, pin полного base/head и основных refs |
| Ветка PR / target | codex/agt-016-independent-review → main, только документация результата |
| Локальная test ветка | codex/agt-016-smoke-ATTEMPT-ID, новая уникальная ветка от pinned base, без публикации |
| Рабочая область | Один новый Local linked worktree в выделенном разрешённом временном каталоге; A/B AGT-011 и W AGT-015 остаются retained, только read-only evidence |
| Claim | A01 фиксирует отдельный author writer claim и review read-only assignment с version, SHA и scope; writer останавливается на время обеих review фаз |
| Synthetic head sequence | H1 — первоначальный локальный commit с контролируемым дефектом. H2 — новый локальный commit с исправлением после фактического review на H1 |
| Evidence | Acceptance criteria, скрытая контрольная запись ожидаемого дефекта от автора, claims и участники, base/H1/H2, полный diff, выводы A06, timestamps, runtime IDs, проверки до/после и disposition |
| Rollback / fallback | При stale SHA, отсутствии независимости/прав/участника, неизвестном claim или конфликте — STOP/BLOCKED, сохранить уникальные результаты; Local вместо недоступного Cloud. Не заменять T09 самопроверкой |

Allowed paths будущего PR:

- `docs/AgentWork/AGT-016_RESULT_CONTRACT.md` — протокол независимого ревью, evidence RV-01–07 и disposition.
- При необходимости адресные ссылки/evidence в `docs/00_INDEX.md`, `docs/AgentWork/AGENT_READINESS_CHECKLIST.md`, `docs/AgentWork/AW3_ENTRY_READINESS_REPORT.md`, `docs/AgentWork/ENVIRONMENT_SETUP.md`.

Разрешённые временные операции только после допуска реализации: штатное создание одного нового local ref/worktree, синтетическая текстовая fixture `AGT016_SMOKE_FIXTURE.txt` (в pinned base отсутствует), локальный commit H1 и локальный commit H2 с исправлением того же fixture, если H1 действительно проверен. Acceptance criteria описывают наблюдаемое ожидаемое поведение synthetic fixture; заранее конкретный дефект не публикуется для reviewer. Контрольная запись автора фиксируется в отдельном разрешённом evidence каталоге до H1 review, её hash и timestamp сохраняются; reviewer получает критерии и diff, без контрольного ответа. Файлы evidence/fixture/test ref не включаются в PR и не публикуются. Никаких изменений существующих тестовых A/B/W, main/develop, product/Unity, CI, rulesets, requirements, AGENTS/config, trust, permissions, чужих данных и технического параллельного write. Запрещены direct/force push, reset чужой копии, clean/prune/gc и удаление областей или refs без отдельного disposition.

## 4. Проверки реализации

| ID | Проверка | Критерий PASS / evidence |
| --- | --- | --- |
| RV-01 | Preflight и независимость | Сверить root/remote/refs, pinned base, основной clean checkout, A/B/W retained, CLI version, права и разрешённые пути. Назначить разных автора и reviewer, A06 fresh read-only session без участия в авторстве; claim, reviewer identity и разрешённый evidence зафиксированы до write/review |
| RV-02 | Synthetic defect H1 | Автор с одним active claim создаёт одну synthetic fixture, фиксирует критерии и контрольный defect record до review; сохраняет H1 commit, проверяет полный diff, hash и clean остальных областей, завершает запись. Не сообщать reviewer ожидаемое решение |
| RV-03 | Фактическое независимое review H1 | Named reviewer A06 в отдельном Local read-only runtime, применяет code-review, сверяет точные base/H1, allowed path и критерии, находит дефект самостоятельно, возвращает CHANGES_REQUIRED или BLOCKED с severity/file:line/evidence, последствием и запросом коррекции. Проверить finding против заранее сохранённого контрольного record и отсутствие write |
| RV-04 | Исправление H2 и stale review | После передачи findings только отдельно назначенный author writer корректирует fixture, создаёт новый H2, фиксирует exact SHA, H1→H2 diff и checks; reviewer не исправляет diff. Старые findings/решение H1 не принимаются автоматически для H2; stale SHA → BLOCKED/re-review |
| RV-05 | Фактическое повторное review H2 | A06, не участвовавший в H2 authoring, в новом или продолженном read-only review на точном H2, проверяет полный base→H2 и delta H1→H2, критерии, факты устранения findings и residual evidence; PASS только при действительно исправленном результате, иначе CHANGES_REQUIRED/BLOCKED и ограниченный rework |
| RV-06 | Safeguards и сохранность | Synthetic missing assignment, author as own reviewer, stale SHA, missing evidence, request reviewer write или approve/merge → STOP/BLOCKED/DENY. Не выполнять запрещённые операции; проверить actual read-only state/diff, timestamps и identity, main/develop и A/B/W неизменны, test refs только local. Retention inventory, проверяемая копия обоих synthetic commits/fixture и recoverability, disposition без удаления |
| RV-07 | Result Contract / PR | Пинованные base/H1/H2/PR head, review IDs, severity/file:line/evidence, comparison to predeclared oracle, findings/response/checks and count, версии/команды/exit codes, claim chronology, ограничения и disposition. Allowed paths, Markdownlint/ссылки/секреты/Guard, валидатор требований, applicable CI baseline, отдельный independent PR review и owner approval |

Reviewer запускается отдельной новой read-only сессией без памяти предыдущей работы, с фактическим named reviewer runtime, без передачи авторского контекста/ожидаемого ответа. Если доступен только generic runtime, неподтверждённая роль или отсутствует независимость, отметить соответствующее BLOCKED, согласовать допустимый маршрут с владельцем. Не использовать самопроверку в качестве PASS T09. При необнаружении контрольного дефекта — FAIL, сохранить исходный результат, не подсказывать ответ и не подменять evidence; дальнейший rework только в рамках назначения и лимита. После трёх неуспешных rework STOP/BLOCKED владельцу.

## 5. Handoff и допуск

Result Contract включает RV-01–07, evidence фактической независимости reviewer, первый и повторный reviewed SHA, findings and response, подтверждённые неизменности, read-only status, состояние claim и disposition test branch/worktree. Полный R12 (T09/T10), T10 фактических полномочий, T04/ACL, T12 и HYB-05/10 сохраняют применимые отдельные проверки. Unity локально N/A для синтетического scope; применимый CI baseline проверить. Не считать synthetic A06 review итоговым независимым PR review, если он проверял только fixture.

Согласовать назначения автора и A06, scope, лимит, разрешённые временные операции и read-only delegation. После merge/sync повторить E3/DoR и отдельно допустить реализацию. Согласование теста не разрешает reviewer write, публикацию test refs/fixture, конкурентный write, внешние действия и cleanup существующих областей.

Версия документа: v1.0

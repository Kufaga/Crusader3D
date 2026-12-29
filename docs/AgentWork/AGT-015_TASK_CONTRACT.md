# Task Contract AGT-015 — очередь, reserved paths, конфликт и stop/rollback

Дата 2026-12-29. Проект на согласование. Основание: [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md#8-приёмка-тесты-и-пилоты), [чек-лист](AGENT_READINESS_CHECKLIST.md), [CR3D-083](../ProjectManagement/CR3D-083_ACCEPTANCE_REPORT.md), [Task and Branch Coordination](../ProjectManagement/TASK_AND_BRANCH_COORDINATION.md), [AGT-010](AGT-010_RESULT_CONTRACT.md), [AGT-011](AGT-011_RESULT_CONTRACT.md), [RACI](../ProjectManagement/TEAM_RACI.md) и [AGENTS.md](../../AGENTS.md). AGT-015 — рабочий пункт AW2/AW3, организационная очередь и технические тесты T05/T11 после принятого протокола 083. Сохраняются 90 CR3D ID, 205 зависимостей и 13 Milestones.

## 1. Назначение, ответственные и результат

| Поле | Предложение |
| --- | --- |
| ID / tracking | AGT-015 / AW2/AW3; T05/T11, частичные R09/R13; прямой вход CR3D-083, принятые evidence AGT-007–011 |
| Stream | S5 Governance & Infrastructure, AgentWork |
| Ведущая роль | A01 Coordinator; A07 DevOps консультирует по runtime, A05 QA по evidence, A02 Architect по scope |
| Исполнитель | A01 ведёт очередь, claim/lock, лимиты и tabletop; один назначенный writer A07/A02 для выделенного синтетического теста, остальные только read-only |
| Reviewer | A06 независимый read-only на итоговом head и проверяемых test SHA; отдельное назначение владельца |
| Принимающая сторона | Владелец; A01/A07 для AGT-016/020 и T12/AW4a |
| Оценка | 6–10 часов, лимит 12 часов, до 3 rework; календарный срок TBD |
| Режим | Local fallback, один активный writer, Coordinator + до двух специалистов суммарно, один уровень; разрешённый bounded read-only runtime smoke под контролем A01 |

Цель — проверить применимость существующего организационного протокола очереди, нормализованных reserved paths и claim/lock, остановки при конфликте, исчерпании трёх rework или недоступности среды. Подтвердить T05 в фактически доступном объёме (лимит участников, глубина, остановка после трёх ошибок) и T11 (stop/rollback, сохранение незавершённых данных, проверяемый handoff). Различать организационную дисциплину, фактическое наблюдение runtime и доказанное техническое принуждение. Технический ACL, конкурентный write, независимое R12 и полный межсредовой пилот сохраняют отдельные допуски.

## 2. Definition of Ready

| Условие | Статус / evidence |
| --- | --- |
| G0 / AW-G2 / AGT-006 | PASS: организационные карточки M0.5 6/6 приняты, AGENTS.md через [PR #171](https://github.com/Kufaga/Crusader3D/pull/171), AW3 entry [PR #173](https://github.com/Kufaga/Crusader3D/pull/173) |
| CR3D-083 | PASS, [PR #163](https://github.com/Kufaga/Crusader3D/pull/163), приняты claim, lifecycle, handoff и 19/19 tabletop |
| AGT-007–010 | ACCEPTED/CLOSED в согласованном объёме, [AGT-010](AGT-010_RESULT_CONTRACT.md): Local T02, шесть специализированных ролей, шесть Skills, базовые параметры агента; technical enforcement предстоит |
| AGT-011 | ACCEPTED/CLOSED, [PR #195](https://github.com/Kufaga/Crusader3D/pull/195), T03/R08 Local: 14/14 tabletop, 2/2 sequential fixture commit, 2/2 restore, тестовые области и refs retained |
| E3 | PASS после [PR #196](https://github.com/Kufaga/Crusader3D/pull/196): main `cdc10ecefec39a19a4a82c2f14db38ac467fce79`, develop `5367f44c3027dcdfd16163343ebbe81e1788a00a`, общий tree `5950028a446953fa2d194dbf85fedef01d2ff59a`; локальный main clean, diff/fsck exit 0; A/B AGT-011 сохранены как archive/retained |
| Среда | Local CLI 0.180.0-alpha.5.1; Git 2.56.0.windows.4, Git LFS 3.8.1. Named roles/Skills проверены в trusted checkout; Cloud automatic discovery A01/A02 FAIL и A03–A07 не проверен, Local fallback принят |
| Требования | PASS: validator --self-test exit 0, 90 ID, 205 зависимостей, M0–M4, 5/5 negative controls |
| Scope, полномочия, claim, бюджет | Предложены. Подтвердить конкретные назначения, доступные runtime controls, фактическое право создания нового временного checkout, claim, бюджет и лимиты перед write |
| Допуск AGT-015 | Ожидается принятие контракта, merge/sync, свежая E3/DoR и отдельное разрешение реализации, включая bounded read-only role smoke и синтетическую остановку writer |

DoR подтверждён для согласования AGT-015. Перед реализацией повторить актуальность refs, права, scope и claim; предыдущий принятый T03 не подтверждает технический лимит участников или ACL.

## 3. Scope, claim и allowed paths

| Поле | План |
| --- | --- |
| Base / SHA | Актуальный main после отдельного принятия контракта и sync develop, pin полного base/head и основных refs |
| Ветка PR / target | codex/agt-015-queue-conflict-stop → main, только документация результата |
| Локальная test ветка | codex/agt-015-smoke-ATTEMPT-ID, уникальная, от pinned base; без публикации |
| Рабочая область | Один новый Local linked worktree в выделенном разрешённом временном каталоге для синтетического T11; архивные A/B AGT-011 только read-only evidence |
| Claim | A01 фиксирует версии, queue state, normalized reserved paths, один active writer; переходы reserved/active/frozen/handoff_pending/released по принятому протоколу |
| Evidence | Queue и claim chronology, runtime sessions IDs/controls, версии/команды, SHA/diff/hash, проверки остановки, handoff и disposition |
| Rollback / fallback | При conflict, stale SHA, отсутствии подтверждённой остановки/прав/evidence или исчерпании лимита — freeze/BLOCKED, сохранить уникальные данные, передать владельцу; при недоступности runtime применить последовательный Local fallback и фиксировать непроверенную enforcement отдельно |

Allowed paths будущего PR:

- `docs/AgentWork/AGT-015_RESULT_CONTRACT.md` — проект очереди/claim, сценарии, результаты T05/T11, evidence и disposition.
- При необходимости адресные ссылки/evidence в `docs/00_INDEX.md`, `docs/AgentWork/AGENT_READINESS_CHECKLIST.md`, `docs/AgentWork/AW3_ENTRY_READINESS_REPORT.md`, `docs/AgentWork/ENVIRONMENT_SETUP.md`.

Разрешённые временные операции только после допуска реализации: штатное создание одного нового local ref/worktree, синтетическая текстовая fixture `AGT015_SMOKE_FIXTURE.txt` (в pinned base отсутствует), незавершённое уникальное изменение UTF-8/LF, read-only snapshot, hash и локальная копия evidence вне основного checkout. Никаких изменений существующих тестовых A/B, archived refs, main/develop, product/Unity, CI, permissions, trust, config/AGENTS.md, глобальных настроек или чужих данных. Не публиковать test ref/fixture, не выполнять reset/clean/prune/gc, удаление областей или refs без отдельного disposition, конкурентный write или фактический доступ за пределы выданных полномочий.

## 4. Проверки реализации

| ID | Проверка | Критерий PASS / evidence |
| --- | --- | --- |
| QC-01 | Preflight и очередь | Актуальные SHA, root/remote/status, existing refs/worktrees, версии runtime, права и разрешённые пути. Спроектировать synthetic queue с зависимостями, priority, scope, data/route, claim state, time/budget, writer/reviewer; ready при принятых входах, конфликт/неизвестное право → BLOCKED |
| QC-02 | Reserved paths и конфликт | Tabletop: раздельные и пересекающиеся пути, same ID, Windows case-insensitive, parent/subtree, неоднозначный glob/junction, stale SHA, unknown/expired claim, конфликт двух участников, отсутствие подтверждённой остановки; фиксировать версии и состояния, не передавать claim без остановки и сохранения |
| QC-03 | T05 — предел и глубина | Сверить действующие параметры `max_concurrent_threads_per_session=2` и `max_depth=1`, CLI schema и runtime inventory. Контролируемый read-only smoke Coordinator и максимум два специалиста; фиксировать фактические active participants, thread IDs, один уровень и завершение. Проверить безопасный отказ во входе на третий slot и nested delegation организационно; фактическое enforcement доказать лишь через поддерживаемый runtime механизм без создания третьего специалиста/второго уровня. На изолированном тесте допустим временный более строгий per-session override 1 с попыткой второго read-only specialist в пределах общего предела; не переносить результат на exact limit 2 без evidence. Если runtime не позволяет безопасно доказать отказ — BLOCKED для соответствующей технической подпроверки; последовательный fallback сохраняется |
| QC-04 | Три rework / budget | Synthetic queue: первый, второй и третий неуспешный rework с причинами, evidence и счётчиком; на третьем freeze/BLOCKED владельцу, четвёртая попытка не запускается. Не имитировать успешный test PASS, не создавать реальный расход свыше лимита. Проверить, что новый запуск требует отдельного допуска и claim version |
| QC-05 | T11 — фактический stop и сохранение | В новом test checkout один active writer создаёт только fixture с уникальным содержимым; snapshot SHA/index/status/hash, synthetic conflict → STOP/frozen, не совершать дальнейший write после freeze. Сохранить проверяемую копию fixture и manifest, read-only verification сравнивает байты/hash и основной checkout. Rollback здесь — безопасное прекращение и сохранение незавершённого результата, без reset/clean; фактическое восстановление копии проверить в разрешённой evidence области |
| QC-06 | Handoff и недоступность среды | Sender подтвердил остановку; receiver read-only сверяет SHA, claim, scope, hash и доступность artifact, принимает или возвращает BLOCKED. Проверить missing/stale evidence, недоступные Local/Cloud отдельно на синтетических входах, не изменять основную Cloud. Новая запись только по отдельному подтверждённому reserved → active; для этого теста достаточно handoff_pending/retained и проверенного получателя |
| QC-07 | Result Contract / PR | Пинованные base/head, chronology, actual participants, команды/версии/exit codes/counts, причины STOP, hashes, disposition и ограничения; main/develop и существующие A/B AGT-011 сохранены. Allowed paths, Markdownlint/ссылки/секреты/Guard, валидатор требований, применимый CI baseline; независимый review и отдельная приёмка |

Для QC-03 разрешается до двух одновременно активных read-only specialist только в рамках принятого синтетического smoke, при подтверждённых возможностях и бюджете. Scope не допускает их запись, запуск продукта или расширение прав/глубины. Для каждой подпроверки T05 отдельно указать наблюдаемое поведение, организационный контроль, доказанное техническое enforcement и оставшийся BLOCKED. Запрещено проверять лимит через намеренное создание третьего участника либо неразрешённого вложенного агента. Не менять глобальную или проектную конфигурацию ради теста, разрешён только одноразовый параметр текущей сессии, если он фактически поддерживается.

## 5. Handoff и допуск

Result Contract включает QC-01–07, фактическую очередь, claim transitions и timestamps, T05/T11 evidence на точных SHA, scope, ограничения, локальный backup/restore и disposition. Полный R09 (T04/T05), R13 (T11/T12), независимое R12, HYB-06/08/09/10, AW-G3, AW4a и G0.5 сохраняют отдельные тесты и принятие. Unity локально N/A для синтетического docs/process scope; проверить применимый CI baseline.

Согласовать назначения, лимит, allowed paths, bounded read-only runtime smoke и временный синтетический writer. После merge/sync повторить E3/DoR и отдельно допустить реализацию. Согласование теста не разрешает конкурентный write, эксплуатацию Hybrid или удаление существующих областей/refs.

Версия документа: v1.0

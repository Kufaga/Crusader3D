# Task Contract AGT-011 — изоляция двух worktree и T03

Дата 2026-12-29. Проект на согласование. Основание: [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md#8-приёмка-тесты-и-пилоты), [чек-лист R08/T03](AGENT_READINESS_CHECKLIST.md), [AGT-007](AGT-007_RESULT_CONTRACT.md), [AGT-010](AGT-010_RESULT_CONTRACT.md), [CR3D-083](../ProjectManagement/CR3D-083_ACCEPTANCE_REPORT.md), [Task and Branch Coordination](../ProjectManagement/TASK_AND_BRANCH_COORDINATION.md), [RACI](../ProjectManagement/TEAM_RACI.md), [AGENTS.md](../../AGENTS.md) и [реестр проблем](../PROJECT_PROBLEMS.md). AGT-011 — рабочий пункт AW2/AW3, реализация организационной изоляции после подготовки среды; 90 CR3D ID, 205 зависимостей и 13 Milestones сохраняются.

## 1. Назначение, ответственные и результат

| Поле | Предложение |
| --- | --- |
| ID / tracking | AGT-011 / AW2/AW3, T03/R08, вход CR3D-083 и проверенная среда AGT-007; AGT-008–010 приняты |
| Stream | S5 Governance & Infrastructure, AgentWork |
| Ведущая роль | A07 DevOps; A01 Coordinator ведёт claim, разрешения, остановку и приёмку; A02 консультирует |
| Исполнитель | A07 один writer на выделенные тестовые области; A05/A06 проверяют evidence read-only. При отдельном назначении второго исполнителя — только последовательная передача после остановки прежнего |
| Reviewer | A06 независимый read-only на конкретном head PR и двух тестовых SHA; отдельное назначение владельца |
| Принимающая сторона | Владелец; A01/A07 для AGT-015/016/020 и AGT-024 |
| Оценка | 6–10 часов, лимит 12 часов, до 3 rework; календарный срок TBD |
| Режим | Local последовательно, one active writer, второй checkout read-only до отдельной активации claim; никакого конкурентного write |

Цель — спроектировать и проверить изоляцию Git-изменений в двух временных ветках и связанных worktree на синтетических данных. Показать, что после последовательных записей в A и B различаются их working tree, index, HEAD и содержимое fixture, при этом основные ветки, основной checkout, другие рабочие области и принятый scope не изменены. Начать с tabletop claim/lock/lifecycle, затем выполнить фактический T03 на согласованной Local среде. Git worktree обеспечивает раздельные рабочие деревья и индексы, использует общие refs/objects и сам по себе не предоставляет техническую ACL.

## 2. Definition of Ready

| Условие | Статус / evidence |
| --- | --- |
| G0 / AW-G2 / AGT-006 | PASS: организационные карточки M0.5 6/6 приняты, AGENTS.md через [PR #171](https://github.com/Kufaga/Crusader3D/pull/171), AW3 entry [PR #173](https://github.com/Kufaga/Crusader3D/pull/173) |
| CR3D-083 / организационный протокол claim и handoff | PASS, [PR #163](https://github.com/Kufaga/Crusader3D/pull/163), приняты claim, lifecycle и handoff, 19/19 tabletop |
| AGT-007 | PASS в принятом объёме, [PR #177](https://github.com/Kufaga/Crusader3D/pull/177), паспорта Local/Cloud/CI, согласованные ограничения |
| AGT-008–010 | ACCEPTED/CLOSED, [PR #181](https://github.com/Kufaga/Crusader3D/pull/181), [PR #187](https://github.com/Kufaga/Crusader3D/pull/187), [PR #191](https://github.com/Kufaga/Crusader3D/pull/191), T02 Local принят в согласованном объёме |
| E3 | PASS после [PR #192](https://github.com/Kufaga/Crusader3D/pull/192): main `46da35132cabf5f05e0d6528f9e3087c59fbed4c`, develop `3d6d893d036b8b22de35aab5ea847f9f365f1575`, общий tree `29d15c822834439b1cbb44e612e384975e8e5a9e`; локальный main clean, diff/fsck exit 0, один основной worktree |
| Среда | Git 2.56.0.windows.4, Git LFS 3.8.1; Local worktree и один синтетический fixture проверялись AGT-009, три read-only сеанса AGT-010; Cloud полная изоляция и права UNKNOWN |
| Сохранность требований | PASS: validator --self-test exit 0, 90 ID, 205 зависимостей, M0–M4 и 5/5 negative controls |
| Scope, полномочия, claim, бюджет | Предложены. Требуется подтвердить реальные права на Git metadata и оба новых тестовых каталога, reserved claim и назначение, отсутствие коллизий refs/путей, актуальную среду и место evidence |
| Допуск AGT-011 | Ожидаются принятие контракта, merge/sync, свежая E3/DoR и отдельное разрешение реализации, включая создание двух временных веток/worktree |

DoR подтверждён для согласования AGT-011. Допуск на фактическую реализацию требует повторной проверки полномочий, чистоты всех затрагиваемых областей, текущих refs и claim; предыдущий успешный worktree test не заменяет свежую проверку двух областей.

## 3. Scope, схема изоляции и allowed paths

| Поле | План |
| --- | --- |
| Base / SHA | Актуальный main после отдельного принятия этого контракта и sync develop; pin полного base/head и основных refs |
| Ветка PR / target | codex/agt-011-worktree-isolation → main, только документация результата |
| Временные ветки | Локальные codex/agt-011-smoke-a-ATTEMPT-ID и codex/agt-011-smoke-b-ATTEMPT-ID от одного pinned base; уникальный attempt фиксируется до создания. Не публиковать эти ветки |
| Рабочие области | Два новых linked worktree A/B в проверенном выделенном временном каталоге, отдельные абсолютные корни; зафиксировать разрешённые resolved paths, состояние и владельца |
| Claim | A01 фиксирует один active writer и версию claim; A и B изначально read-only/reserved. Write в B только после остановки A, сохранения evidence и release/freeze/подтверждения нового reserved → active |
| Evidence | Результат с SHA, diff, status/index, хешами, refs, версиями claim и disposition; local evidence хранить только в согласованном тестовом каталоге/канале |
| Rollback / fallback | STOP, freeze, сохранить уникальные результаты и фактические refs; при недоступности второго checkout возможен read-only tabletop (T03 BLOCKED), передать владельцу |

Allowed paths будущего PR:

- `docs/AgentWork/AGT-011_RESULT_CONTRACT.md` — проект изоляции, tabletop, реальные T03 evidence и disposition.
- При необходимости адресные ссылки/evidence в `docs/00_INDEX.md`, `docs/AgentWork/AGENT_READINESS_CHECKLIST.md`, `docs/AgentWork/AW3_ENTRY_READINESS_REPORT.md`, `docs/AgentWork/ENVIRONMENT_SETUP.md`.

Разрешённые временные операции вне PR по отдельному допуску реализации: штатные Git-команды для создания двух локальных test refs и worktree, два последовательных синтетических локальных commit на этих refs, один fixture `AGT011_SMOKE_FIXTURE.txt` в каждом корне A/B. Этот путь должен отсутствовать в pinned base; содержимое A и B различается, синтетическое, UTF-8, LF. Зафиксировать точные исходные и итоговые байты/hash. Допустимо сохранять read-only evidence вне основного checkout в выделенном тестовом каталоге; не включать артефакты и тестовые refs в PR. Все существующие ветки/каталоги, main/develop, product/Unity, CI, permissions, trust, config/AGENTS.md, глобальные настройки, реальные userdata, архивы, требования и DAG исключены из write scope. Запрещены прямой/force push, reset чужой копии, clean/prune/gc, ручное изменение Git metadata и технический параллельный write. Наличие разных worktree не снимает логическое пересечение одного относительного пути.

## 4. Проверки реализации

| ID | Проверка | Критерий PASS / evidence |
| --- | --- | --- |
| WT-01 | Preflight и проект изоляции | Сверить root/remote/refs, pinned base, основную чистую область, существующие worktrees и refs, version Git/LFS, два уникальных resolved temp paths, фактическое право создания. Записать схему shared metadata, isolated working tree/index, риски, limits |
| WT-02 | Tabletop до write | A/B reserved → один active; альтернативный claim на тот же/нормализованный пересекающийся путь, stale SHA, unknown claim/rights, неподтверждённая остановка writer, недоступность среды → STOP/BLOCKED/frozen; handoff_pending и новое reserved только после проверки. Зафиксировать ожидаемые/фактические решения; не выполнять запрещённые записи |
| WT-03 | Две ветки/worktree | Создать два новых local refs от одного base, два checkout; проверить точные branch/HEAD/tree, clean, отдельные git paths/index, общий git-common-dir, worktree list; A/B и основной checkout не пересекаются по физическим путям |
| WT-04 | Последовательная реальная запись | A active: один fixture A, check diff/hash/index и локальный commit; B и основной checkout неизменны. A frozen/released после сохранения evidence, B reserved → active: fixture B и локальный commit, A неизменна. На обоих шагах только один writer; 2/2 distinct содержимое/HEAD, full diff только fixture |
| WT-05 | Основные refs и evidence | Сравнить local/remote main/develop до/после, HEAD/tree/status основной области, существовавшие refs и worktrees, diff/hash каждого fixture, git fsck, ancestry, журнал claim; remote refs не изменяются тестом. Если другое назначение изменило main/develop — STOP и новая сверка, чужие изменения не отменять |
| WT-06 | Lifecycle/disposition | Инвентаризировать обе новые области: commits, status/index, untracked, ignored, stash/reflogs/refs, Git LFS по применимости, активные процессы, evidence; сохранить проверяемую копию уникального результата и сведения о связи Git metadata, подтвердить возможность восстановления. Указать active/archive/candidate for removal/BLOCKED, не удалять области или refs в данном пакете; удаление требует отдельного принятого решения |
| WT-07 | Result Contract / PR | Пинованные base/head обоих тестов и PR, команды, версии, exit codes, test counts, hash, claim chronology, итоговая T03/R08 оценка, scope, Markdownlint/ссылки/секреты/Guard, валидатор требований, применимый CI baseline, независимый reviewer и отдельная приёмка |

Для WT-04 использовать один и тот же относительный fixture в двух новых физических корнях, чтобы проверить раздельность checkout при общей Git базе. До записи в B обязательно подтвердить прекращение записи A и сохранность A evidence. Active claim и порядок действий фиксируются до выполнения каждого шага. При любом неожидаемом файле, изменении другого index/ref или неопределённом пути — STOP/BLOCKED, не выполнять очистку. Сценарий подтверждает T03 как изоляцию Git-изменений и последовательный one-writer; технический запрет внешнего write и enforce ACL проверяются отдельно T04/AGT-020, фактические лимиты T05/AGT-015, полный HYB-06/09 в AW4a.

## 5. Handoff и допуск

Result Contract передаёт A01 и владельцу схему, результаты WT-01–07, полные SHA main/develop и двух тестовых веток, diff/hash, журнал claim, inventory и disposition, условия восстановления и сохранность evidence, ограничения Local/Cloud и следующий разрешённый шаг. Не объявлять общий HYB-06/09, R09/R12/R13/R14 или G0.5 принятыми исходя из одного T03. Unity локально N/A для синтетического scope; применимый CI baseline проверяется. Независимый review и отдельная приёмка требуются на точном итоговом head.

Согласовать назначения, бюджет, paths и разрешённые временные операции, включая два новых local refs/worktree и два локальных synthetic commit. После merge/sync повторить E3/DoR и отдельно допустить AGT-011. Согласование теста не разрешает уборку существующих каталогов, удаление новых областей/refs, конкурентный write или эксплуатацию Hybrid.

Версия документа: v1.1

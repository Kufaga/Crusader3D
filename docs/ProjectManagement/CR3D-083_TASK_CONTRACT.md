# Task Contract CR3D-083 — синхронизация задач и веток (O-04)

Версия 1.0, проект на согласование от 2026-12-25. [Issue #74](https://github.com/Kufaga/Crusader3D/issues/74). Предшественник CR3D-082 принят. Контракт подготовлен по указанию владельца; реализация 083 требует отдельного допуска.

## 1. Идентификация и ответственные

| Поле | Предложение |
| --- | --- |
| ID / Issue | CR3D-083 / [#74](https://github.com/Kufaga/Crusader3D/issues/74) |
| Epic / Stream | EP-17 / S5 Governance & Infrastructure |
| Milestone / окно | M5 — Research & Foundation; AW2/M0.5 |
| Ведущая роль | A01 Coordinator; A04 Developer и A05 QA консультируют по workflow и проверке |
| Исполнитель | Предлагается одна локальная сессия Codex в Crusader3D, A01; подтвердить перед началом |
| Reviewer | Отдельный read-only проверяющий по назначению владельца; владелец отдельно принимает результат |
| Принимающая сторона | Владелец; CR3D-084 (A08/A01) после принятия 083 и 088; AW3/AW4a для технических проверок |
| Приоритет и оценка | P1 по O-04; предложенная оценка 4–6 часов, лимит 8 часов суммарной работы и до 3 rework; календарный срок TBD |
| Режим | Один writer, последовательная документационная работа и tabletop на синтетических задачах, без допуска к параллельному write |

Входы — [O-03](O-03_ACCEPTANCE_REPORT.md), [паспорта потоков](WORKSTREAMS.md), [межпоточный handoff](CROSS_STREAM_HANDOFF.md), [результат CR3D-082](CR3D-082_ACCEPTANCE_REPORT.md), [TEAM_RACI](TEAM_RACI.md), [CR-2026-002](CR-2026-002_M05_AGENTWORK.md), [CR-2026-003](CR-2026-003_HYBRID_AGENTWORK.md), [план AgentWork](../AgentWork/AGENTWORK_IMPLEMENTATION_PLAN.md#5-единый-handoff-и-контракты).

## 2. Цель и объём

Результат — согласованный workflow параллельной работы и передачи контекста: правила claim, lock, conflict resolution, Task/Result Contract и Handoff с проверяемым tabletop exercise. Существующий DAG, O-03 (90/90, 63/63), роли и границы CR3D-082 сохраняются.

В объём включено:

- Описать одно место регистрации claim на CR3D-ID, назначение writer, exact base/head SHA, scope, allowed paths, среду, время последнего обновления, lock и состояние записи. Определить условия получения, продления, передачи, снятия и проверки lock, остановку обоих при конфликте, восстановление незавершённых данных, эскалацию владельцу. Один writer на файл, без самовольных reset, принудительного перезаписывания или удаления чужих данных.
- Описать синхронизацию Git: актуальные refs, чистота checkout, ветка на согласованном SHA, изоляция worktree, PR target, diff/evidence, повторное review при новом head, owner approval, merge/post-merge и sync. Для lifecycle определить инвентаризацию commits, stash, untracked, ignored, связанные refs и evidence; disposition согласуется до удаления. Worktree не является sandbox.
- Уточнить Task/Result Contract и единый Handoff с полями ExecutionEnvironment, EnvironmentID, RequiredCapabilities, BaseSHA/HeadSHA, EnvironmentConstraints, HandoffTarget, EvidenceLocation, FallbackEnvironment. Включить Cloud → Local и Local → Cloud, подтверждение остановки прежнего writer и принятия новым, запрет передачи токенов, cache и запрещённых данных, восстановление контекста из Issue/PR/SHA без памяти чата. При недоступной среде — BLOCKED либо согласованный fallback.
- Проверить документарный tabletop с двумя конкурирующими задачами, пересечением путей, разными ветками и SHA; дополнительно проверить неполный handoff, передачу lock, dirty worktree, stale SHA, отсутствие среды/прав и недопустимое удаление уникальных результатов. Зафиксировать ожидаемое и фактическое решение, evidence и следующий шаг.

Фактические настройки GitHub, ACL, правила веток, AGENTS.md, конфигурации Codex/Skills, автоматический lock-сервис, реальные конкурентные writer, межсредовой процессный пилот, создание и удаление рабочих областей для HYB-06/09 и техническое тестирование среды относятся к отдельным допускам AW3/AW4a. Не объявлять HYB-02/04/05/06/07/09 PASS по одному tabletop. Не изменять M0–M4, MVP, архитектуру игры, 90 CR3D-ID, 205 зависимостей, Issue body, Milestones, принятые роли/Stream и RACI. Не закрывать O-04 до принятия 084.

## 3. Проверка DoR

| Условие | Статус и evidence |
| --- | --- |
| Цель, границы и критерии | PASS — [Issue #74](https://github.com/Kufaga/Crusader3D/issues/74), [Backlog](../../BACKLOG.md) |
| Прямая зависимость | PASS — [CR3D-082 #73](https://github.com/Kufaga/Crusader3D/issues/73) closed/completed, [PR #159](https://github.com/Kufaga/Crusader3D/pull/159) |
| Вход AW1 | Роли и RACI приняты, документарный запрет самоуверждения подтверждён; решение о переходе AW2 запрашивается. Отдельная независимая техническая проверка для полного G0.5 ещё предстоит |
| G0 и окно M0.5 | PASS — [G0 GO](https://github.com/Kufaga/Crusader3D/milestone/1), CR-2026-002/003 приняты |
| Входные материалы | PASS для подготовки — результаты O-03 и CR3D-082 приняты, 90/90 ролей и 63/63 межпоточных связи доступны на принятом tree |
| Рабочая среда / E3 | PASS для снимка после [PR #160](https://github.com/Kufaga/Crusader3D/pull/160): O-09 устранена, локальный main актуален, refs совпадают по tree, fsck PASS |
| Исполнитель, reviewer, оценка и лимиты | Предложены в разделе 1; требуется согласование |
| Base SHA и права на write | После принятия подготовительного PR и sync закрепить текущий SHA, проверить разрешённые пути и ветку |
| Отдельное разрешение на CR3D-083 | Ожидается |

**Итог DoR:** зависимость закрыта, входные материалы и среда доступны. Готова к согласованию контракта; для реализации подтвердить переход AW2, назначения, лимиты, новый pinned SHA и отдельное разрешение. G0.5 не принят.

## 4. Рабочая область и разрешённые пути

| Поле | План |
| --- | --- |
| Снимок для планирования | main `b75452d90bbab7185ca3dbdd006083b38d1c8d90`, develop `f54fede6553cc9462d7e27e088e631f164183790`, tree `d1b8c337ec8c3267505f1577e1958783fccfcdf1` |
| Цель следующего PR | main для документации по отдельному согласованию согласно [CONTRIBUTING](../../CONTRIBUTING.md); затем sync develop через PR |
| Base ref / SHA | Актуальный main после интеграции подготовительного PR; подтвердить равные trees и закрепить SHA до write |
| Рабочая ветка | Предлагается `codex/cr3d-083-task-branch-coordination` |
| Среда | Local Crusader3D, один writer, отдельная разрешённая область; симуляции только в памяти или безопасном временном пространстве |
| Claim/lock | Coordinator фиксирует Issue, allowed paths, base SHA, исполнителя и reviewer; пересечение scope или SHA блокирует запись до сверки |
| Rollback | Сохранить незавершённый diff/evidence в разрешённой ветке, сообщить BLOCKED, исправление после merge отдельным PR |

Допустимые пути будущей реализации:

- `docs/ProjectManagement/TASK_AND_BRANCH_COORDINATION.md` — канонический workflow, шаблоны и индексы/правила claim, lock и передачи контекста;
- `docs/ProjectManagement/CR3D-083_ACCEPTANCE_REPORT.md` — evidence tabletop и Result Contract;
- при необходимости адресные ссылки без изменения принятых критериев в `docs/ProjectManagement/CROSS_STREAM_HANDOFF.md`, `docs/00_INDEX.md`, `docs/PROJECT_PROBLEMS.md`, `docs/ProjectManagement/PROBLEM_TRACEABILITY_MATRIX.md`, `docs/AgentWork/AGENT_READINESS_CHECKLIST.md`.

Прямой push, force push, удаление чужих веток/worktrees, обход review, самоуверждение, изменение технических прав и публикация секретов запрещены. Расширение scope требует отдельного согласия.

## 5. Критерии приёмки

| Критерий Issue #74 | Проверяемый результат | Метод проверки |
| --- | --- | --- |
| Определены claim, lock, conflict resolution и передача контекста | 4/4 раздела с однозначным владельцем/состоянием claim, одним writer на путь, условиями передачи/releases, возвращением BLOCKED и SHA/evidence. Полные Task/Result/Handoff с межсредовыми полями | Сверка принятого плана, O-03 и RACI; проверка всех обязательных полей, отрицательных условий, отсутствие новых рёбер и расширения технических прав |
| Сценарий с конкурирующими задачами проверен | Tabletop с двумя синтетическими задачами, пересекающимися путями/ветками и разными SHA, остановка конфликтующей записи, разрешение через Coordinator/владельца, приемлемая передача claim | Протокол с ожидаемыми и фактическими решениями; не менее одного положительного и отрицательного сценария, без реальных конфликтующих writer или изменения protected refs |

Предложенные tabletop проверки:

| Сценарий | Ожидаемый результат |
| --- | --- |
| Два чистых work scope без пересечений, оба допущены | Условия совместимости документированы; фактический параллельный write остаётся вне scope |
| Два претендента на один путь | STOP обоих до решения Coordinator/владельца, один writer |
| Handoff с неполным evidence или stale head | Возврат/BLOCKED |
| Полный Handoff, старый writer остановлен, получатель подтвердил SHA и scope | Перенос claim после подтверждения |
| Dirty worktree или unique stash/untracked | STOP, инвентаризация и сохранение, без удаления |
| Недоступная среда или право | BLOCKED либо owner-approved fallback |
| Новый сеанс без истории чата | Восстановление контекста из Issue/PR, SHA и контрактов либо BLOCKED |

При реализации приложить проверяемый diff, протокол tabletop, Result Contract, доказательства сохранности 90/205 и M0–M4, Documentation CI и Repository Guard. [Общий DoD](../../BACKLOG.md#общий-definition-of-done) и отдельная приёмка владельца обязательны. Технические проверки HYB и фактическая независимость определяются по отдельному scope.

## 6. Решение владельца

Согласовать Task Contract, переход AW2, назначение исполнителя и reviewer, оценку/лимиты и цель будущего PR. После merge и sync подготовительных документов повторить E3/DoR и отдельно допустить 083. CR3D-088 остаётся отдельной карточкой, 084 зависит от 083 и 088.

Версия документа: v1.0 (проект).

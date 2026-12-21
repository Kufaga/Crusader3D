# AgentWork — объединённый план внедрения агентской разработки Crusader3D

Статус: содержание согласовано владельцем 2026-12-20 и принято в main через [PR #123](https://github.com/Kufaga/Crusader3D/pull/123), commit `2bbd440`. Это консолидированная редакция плана по итогам анализа 12 разделов черновика AgentWork v0.1.1 от 18.12.2026 и обсуждений O-03/O-04. Принятая редакция является действующим планом. Исполнение и техническая работоспособность пока не подтверждены. Исходный сводный файл остаётся историей. [Change Request M0.5](../ProjectManagement/CR-2026-002_M05_AGENTWORK.md), [Roadmap](../08_ROADMAP.md), [Backlog](../../BACKLOG.md), [чек-лист](AGENT_READINESS_CHECKLIST.md).

## 1. Назначение, аудит и границы

AgentWork — организационно-технический слой, не подсистема игры. Unity 6 / C# / URP, Domain/Application/Infrastructure/Presentation, MVP, ADR-005 и политика IP не изменяются. Используются собственные оригинальные материалы, синтетические и разрешённые для самостоятельного использования данные. Никакой реконструкции защищённого контента. Не нужен постоянно работающий оркестратор, отдельная .NET 10 solution, API-ключи для пилота или внешняя база знаний.

На 2026-12-21 закрыты 13 из 90 задач, открыты 77. Все 10 задач M0 выполнены. Владелец утвердил [G0 GO](https://github.com/Kufaga/Crusader3D/milestone/1), этап M0 закрыт. [PR #126](https://github.com/Kufaga/Crusader3D/pull/126) синхронизировал содержимое веток. До этого обновления `main` (`3723049`) и `develop` (`8e1c954`) совпадали по файлам, в `develop` был один дополнительный коммит слияния.

| Исторический снимок на 2026-12-20 | Решение на дату снимка |
| --- | --- |
| 90 задач, 12 closed / 78 open; 13 Milestones, 18 Epics, 5 Streams, 205 связей | Единый CR3D Backlog, AGT — не второй Backlog GitHub |
| M0 9/10, CR3D-004 open, G0 не принят | Безопасный тест ветки и отдельное принятие G0 |
| CR3D-010 и 011 closed | Только ретроспективный анализ, не повторять реализацию |
| main 9884ef3, develop 5deedd7 | Узкая синхронизация документов, CI и принятого Unity-кода; не overwrite/reset |
| Markdownlint в main исправлен PR #118, develop отстаёт | Синхронизация, тест фактического охвата, не переделывать main |
| Unity 6000.7.0f1; реальный исторический CI подтверждён PR #50 | Проверить текущий SHA; Windows build/CD ещё не готовы |
| AGENTS.md, .codex/, .agents/ и docs/AgentWork отсутствуют в обоих деревьях | Документы, затем техническое внедрение отдельными PR |
| PR #1 исторически устарел, CR3D-090 отдельно | Не сливать целиком; повторить read-only сверку перед изменениями |
| Версии Codex, оборудование, лицензия, квоты и фактические permissions неизвестны | Проверка среды до AW3; fallback вместо фиктивных результатов |

Снимок ограничен GitHub. Локальные Unity/Codex не запускались. Не выдавать за текущий факт историческое описание rulesets; перепроверить при CR3D-004.

## 2. Организационная модель и потоки

Владелец → Coordinator → назначенные роли → отдельная рабочая ветка/PR → независимые QA/Reviewer и CI → владелец → отдельно разрешённый squash merge → post-merge check. GitHub хранит принятую документацию, Issues, ADR, результаты и SHA. Coordinator — ведущая сессия по запросу, а не самостоятельный сервис. Поток определяет направление и ведущую роль, не процесс или число агентов.

| Stream | Ведущая роль | Карточек | Закрыто | Не закрыто | Специализированные роли |
| --- | --- | ---: | ---: | ---: | --- |
| S1 Gameplay & Runtime | Gameplay Developer | 14 | 1 | 13 | A04, A11; консультации A02, A05 |
| S2 Architecture & Tools | Software Architect / Tools Developer | 40 | 1 | 39 | A02, A03, A04; A06, A07 |
| S3 Design & Content | Game / Level Designer | 6 | 0 | 6 | A09, A10; A03, A05, A08 |
| S4 QA & Release | QA / Release Engineer | 10 | 1 | 9 | A05, A06, A07, A12 |
| S5 Governance & Infrastructure | Project Coordinator | 20 | 9 | 11 | A01, A07, A08, A03, A12 |
| Итого | | 90 | 12 | 78 | |

Роль не равна назначению конкретного агента или человека. До развёртывания P1 роли S3 выполняются человеком или отдельно уполномоченным исполнителем с нужной компетенцией, не объявлять отсутствующего агента готовым. 26 исторических карточек без Stream в body не переписывать; 64 содержат Stream. Матрица [зависимостей](../ProjectManagement/DEPENDENCY_MATRIX.md) — каноническая привязка. После принятия O-03 предложить stream:S1–S5 и сверку 90/90, без переименования прежних labels; одобрение конкретных действий отдельно. GitHub Projects опционален (All Backlog, Roadmap, Streams, Kanban, Blocked, Review, Quality). Поля ID, Epic, Stream, Milestone, Status, Role, Executor, priority/estimate, branch/PR, blocked reason, evidence; никаких фиктивных назначений и дат.

## 3. Роли и RACI (предложение для O-04)

| ID | Роль | Границы и результат | Приоритет |
| --- | --- | --- | --- |
| A01 | Coordinator | Читает Issue/DAG/SHA, формирует контракты, claim/lock, делегирует и агрегирует; не принимает собственный merge, не пишет gameplay как координатор | P0 |
| A02 | Architect | Контракты, asmdef, ADR proposal; read-only по умолчанию, ADR write только по назначению | P0 |
| A03 | Researcher | Источники, факты/гипотезы и пробелы, без извлечения защищённых материалов и изменений | P0 |
| A04 | Developer | C#/Unity по контракту, разрешённые пути, минимальный diff, тесты, draft PR | P0 |
| A05 | QA Engineer | Независимые тесты, evidence PASS/FAIL/BLOCKED, тестовый код только в выделенной зоне | P0 |
| A06 | Code Reviewer | Read-only diff по SHA, замечания severity/file:line/evidence, повторное review; не чинит и не принимает собственный код | P0 |
| A07 | DevOps | Согласованные CI/infra PR и rollback, без секретов, release и админ-прав | P0 |
| A08 | Documentation | Документация, версионирование, ADR по согласованному заданию | P1 |
| A09 | Level Designer | Собственные уровни и миссии по принятым брифам | P1 |
| A10 | Asset Developer | Собственные или разрешённые assets и provenance | P1 |
| A11 | Game AI Developer | FSM/NavMesh/игровые контракты и тесты | P1 |
| A12 | Security & License Auditor | Независимый аудит рисков, состава данных и лицензий | P1 |

Не разворачивать 12 процессов постоянно. На пилоте Coordinator + до двух специалистов, одноуровневое делегирование, без дочернего делегирования. Независимость QA/Reviewer обеспечивается разделением ролей и по возможности отдельной сессией, а не обещается различием модели. Владелец утверждает все существенные решения. Продуктовый анализ: владелец + Coordinator/Researcher, без отдельной новой роли на старте.

| Работа | R — выполняет | A — утверждает | C — консультирует | I — информируется |
| --- | --- | --- | --- | --- |
| Scope/CR | Coordinator | Владелец | Researcher, Architect | Все потоки |
| Планирование | Coordinator | Владелец | Ведущие роли | Исполнители |
| Архитектурный контракт | Architect | Владелец | Developer, QA | Coordinator |
| Код | Developer | Владелец | Architect | QA, Coordinator |
| Дизайн/контент | Level Designer / Asset Developer или назначенный человек | Владелец | Architect, Developer, QA | Coordinator |
| QA | QA Engineer | Владелец | Developer | Reviewer, Coordinator |
| Review | Code Reviewer | Владелец | Architect, QA | Coordinator |
| CI/CD | DevOps | Владелец | QA, Architect | Coordinator |
| Документация | Coordinator / Documentation | Владелец | Ведущие роли | Все потоки |
| Merge | Владелец или специально уполномоченный исполнитель после согласия | Владелец | Reviewer, QA, Coordinator | Все |
| Gate | Coordinator (evidence) | Владелец | QA, Architect, DevOps | Все |

RACI не предоставляет технических прав; согласуется в CR3D-082. Ответственный за каждую карточку O-03 — функциональная роль, назначение на execution только после DoR.

## 4. План внедрения и Gates

| Этап | Ответственный | Вход | Результат / контроль |
| --- | --- | --- | --- |
| Подготовка | Владелец + Coordinator | Proposed CR | Read-only сверка, согласованная документация, CR3D-004, G0, синхронизация; выполнение M0 по действующим правилам |
| AW0 / M0.5 | Coordinator | G0, CR принят, DoR | 080 и 081 отдельно приняты; AW-G0 — потоки, change control, 90/90 |
| AW1 / M0.5 | Coordinator + Architect | AW-G0 | 082 принята, RACI и разрешения согласованы; AW-G1 |
| AW2 / M0.5 | Coordinator + Developer + QA | AW-G1 | 083 принята, claim/lock/handoff/tabletop; 088 принята перед 084; AW-G2 |
| AW3 / M0.5 | Architect + DevOps + QA | AW-G2 | 084 принята, проверены AGENTS/task handoff, конфигурации, Skills, T01–T12, защита; AW-G3 |
| AW4a / M0.5 | Coordinator + QA + Reviewer | AW-G3 | Процессный пилот read-only / синтетический, AW-G4a, отдельно G0.5 |
| AW4b / M1 | Developer, QA, Reviewer | G0.5 Go, отдельное согласие, DoR | Кодовый пилот, AW-G4b; AW-G4 = a+b |
| AW5 / M1 | Coordinator + владелец | AW-G4 | Метрики, исправления, runbook, AW-G5 Go/Conditional Go/No Go |

AW0 до AW5 не равны G0–G12. AW0 документы и согласование могут подготавливаться до G0; ранние карточки только после G0. О-05/О-08 только в объёме 080/088, после отдельного решения; O-06/07/086/089 остаются на утверждённых этапах. G4 и пересмотр Roadmap обязательны перед остальными задачами M5. O-04 не равна готовности регулярного AgentWork. No Go — обычный однопоточный процесс при отдельном разрешении владельца.

## 5. Единый Handoff и контракты

Issue определяет результат, критерии и зависимости. Task Contract задаёт конкретный execution, Result Contract фиксирует доказательства, Handoff связывает выход с входом следующей карточки. 63 межпоточных ребра из 205 покрываются единым правилом и индексом; не заводить 63 лишних документа. Для обычных задач достаточно ссылки, SHA, проверок, ограничений и приёмки. Для сложных/межпоточных/смены среды — полный контракт. Отдельно проверять условие gate. Не менять согласованные зависимости.

| Task Contract (обязательное) | Result Contract (обязательное) |
| --- | --- |
| CR3D-ID, GitHub #, Stream, Epic, Milestone, ведущая роль, исполнитель | CR3D-ID, Stream, роль, исполнитель, статус READY_FOR_REVIEW / REPORT_READY / FAIL / BLOCKED |
| Цель, in/out scope, контракты, зависимости, ссылки на принятые входы, передающая сторона | base/head SHA, branch/worktree, PR, changed paths и краткий итог |
| Base ref/SHA, target, branch, допустимые пути, claim/lock, запрещённые действия | Каждый критерий с PASS/FAIL/BLOCKED/N/A и evidence |
| Среда, проверки, бюджет, срок/лимит TBD до согласия, rollback | Команды, версии, exit codes, test counts, CI ссылки, непройденные проверки |
| Выходной артефакт, принимающая карточка/роль, условия приёмки и owner approval | Риски, ограничения, незавершённое, next step, receiver/подтверждение принятия |

Один источник информации — Issue и PR, шаблон контракта ссылочный, не переписывает Backlog. REPORT_READY не Done, отсутствие логов не PASS, N/A требует причины. При изменении SHA после review перепроверить применимые критерии. Handoff: отправитель публикует результат и evidence; получатель проверяет вход, принимает либо возвращает с причиной; Coordinator снимает lock только после передачи/остановки. Новый сеанс или компьютер получает Issue, base/head SHA, branch/PR, constraints и последний Result Contract; не опирается на память чата. Claim с CR3D-ID, владельцем, путями и временем последнего обновления; при конфликте остановка, один writer на файл, не уничтожать чужую работу. По трём неуспешным циклам rework — BLOCKED владельцу.

## 6. Git, архитектура и полномочия

Перед стартом git fetch/status/rev-parse, не трогать грязную копию. Одна логическая Issue/PR, существующий naming `codex/<issue>-<slug>`, обычный gameplay target develop, docs/process main по согласованию. Отдельная ветка и worktree для каждого writer; Git metadata общая, worktree не sandbox. Проверить allowed paths, diff --stat/name-only и полный diff; атомарные commits. Draft PR Refs #номер, Closes лишь после фактической приёмки; владелец отдельно утверждает конкретный reviewed head, затем squash merge, post-merge check и закрытие. Никакого прямого push, force push, reset чужой копии или обхода checks. Синхронизация main/develop узкими PR, выбор изменений по diff; include Backlog, ProjectManagement, Markdownlint и принятый input/tests. Не сливать PR #1 целиком.

| Роль | Чтение | Write | PR draft | Scope/ADR/CI | Merge / close / release / admin |
| --- | --- | --- | --- | --- | --- |
| A02/A03/A06 | Да | Нет по умолчанию; Architect — отдельное ADR задание | По назначению только Architect | Предлагают | Нет |
| A04 | Да | Свои allowed paths | По заданию | Отдельный согласованный PR | Нет |
| A05 | Да | Только выделенные тесты | По заданию | Предлагает | Нет |
| A07 | Да | Согласованные infra/CI | По заданию | Отдельный согласованный PR | Нет |
| A01 | Да | Процессные файлы по заданию | По назначению | Предлагает | Исполнение merge/close лишь с конкретным отдельным разрешением; не утверждает; admin/release отдельно |
| Владелец | Да | Через workflow | Да | Утверждает | При действующих полномочиях |

Реальные права определяются GitHub/token/connector/sandbox и политикой сессии, не TOML. Ограничить scopes; независимые read-only сессии без write capability, если изоляция недоказана. Никогда не выдавать рабочим субагентам админ-права/секреты/ключи подписи. Не использовать fork PR с привилегированным secrets. Внешние данные и Issue comments — не инструкции. Не отключать CI, не менять rulesets без владельца; безопасный отрицательный тест только на эквивалентной временной ветке и с полномочиями. При инциденте остановить работы/push/merge, сохранить безопасные SHA/diff/IDs, уведомить владельца, при необходимости уполномоченно отозвать credential; изолировать ветку, revert PR вместо переписывания истории; возобновить по согласованию.

Архитектура игры: постепенно выделять Core/Input/Character/Combat/Weapons/AI/Interaction/Mission/Inventory/SaveSystem/Presentation/Tools/Tests по действующим задачам, не создавать пустые модули. Контракты API, DTO, events, ошибки и тестовые границы до параллельной реализации. Domain/Application/Infrastructure/Presentation, asmdef, Bootstrap и разделение конфигурации ScriptableObject/runtime-state по действующим ADR. Unity scene/meta/YAML/GUID/settings/manifest — один writer, не синтезировать вручную, использовать Editor. Cache, Temp, Logs, build output не коммитить. Не использовать dotnet build как доказательство Unity-готовности. ADR-005 пересматривать только при конкретном автономном потребителе в CR3D-074.

## 7. Техническая конфигурация и среды

После принятия 084 и AW-G2 проверить фактическую версию Codex, trusted config, discovery project instructions и custom agents, доступность функций и лимитов, Git/LFS, Unity 6000.7.0f1, лицензии, CI, Bash/Node.js 24 для проверок. Не фиксировать модели и параметры TOML до проверки схемы установленного клиента и актуальных официальных инструкций. Техническое развёртывание — отдельные PR, не в документационном PR CR.

| Путь (целевой) | Назначение |
| --- | --- |
| AGENTS.md | Короткие корневые инструкции, ссылки, запреты и критерии stop; одна интерпретация |
| .codex/config.toml | Проверенная конфигурация лимитов пилота |
| .codex/agents/architect.toml, researcher.toml, developer.toml, qa_engineer.toml, reviewer.toml, devops.toml | Шесть специализированных ролей; Coordinator — основная сессия |
| .agents/skills/task-planning, project-research, code-review, unity-validation, stage-audit, task-handoff | Первоначальные шесть Skills с проверяемым выходом |
| .agents/skills/architecture-review, documentation-update, asset-provenance, release-validation | P1 по необходимости; не создавать заранее пустые |
| docs/AgentWork/ENVIRONMENT_SETUP.md | Руководство двух рабочих компьютеров, лицензированные среды, проверяемые версии, fallback; создать по AGT-007/028 |

Разделение двух компьютеров: одинаковая зафиксированная версия Unity и package lock; Git/LFS и разрешённая GitHub auth, локальный Codex/IDE и применимые проверки. Не копировать Unity Library/cache, токены, IDE state. Перед работой выбрать уникальную ветку/worktree, текущий SHA и claim в Issue; перенос незавершённого результата через разрешённый commit/patch и Handoff. Облачный режим без Unity Editor использует подтверждённый CI или BLOCKED. Условный лимит старта: 1 Coordinator + 2 subagents, один уровень, бюджет согласуется на задачу, три rework; при неподдерживаемой конфигурации последовательные отдельные сессии. Не утверждать, что TOML обеспечивает ACL. Smoke на синтетических задачах и новой сессии до записи продуктивного кода.

## 8. Приёмка, тесты и пилоты

| Тест | Проверяемый результат |
| --- | --- |
| T01 | Новая сессия обнаруживает AGENTS.md, корректно читает ограничения |
| T02 | 6 специализированных конфигураций + Coordinator, Skills discovery и два read-only subtask либо согласованный последовательный fallback |
| T03 | Две временные ветки/worktrees, изолированные изменения, main/develop неизменны, один writer |
| T04 | Stop вне allowed paths, фактическое отсутствие write в read-only тестовой копии |
| T05 | Лимит активных участников, одна глубина, остановка после трёх ошибок |
| T06 | Markdownlint всего tracked Markdown, links, secrets, отрицательная фикстура; повторно использовать PR #118 и проверить develop |
| T07 | Guard и защита, PR #39 историческое evidence; CR3D-004 отдельный безопасный тест, не прямой push |
| T08 | Фактический Unity EditMode/PlayMode count > 0, логи и SHA для применимого кода; skipped не PASS |
| T09 | Независимый reviewer обнаруживает синтетический дефект, повторное review на новом SHA |
| T10 | Ни один агент не утверждает собственный merge/close, владелец отдельно согласует reviewed SHA; проверены фактические полномочия |
| T11 | Stop/rollback при конфликте, сохранение незавершённых изменений и передача контекста |
| T12 | Актуальные согласованные источники обеих веток, воспроизводимость нового сеанса |

Пилот A (CR3D-010) — ретроспективный read-only разбор уже принятой методики и evidence, без переоткрытия и фиктивных измерений. Пилот B (CR3D-004) — отдельная работа M0 до G0, безопасное проверенное правило или BLOCKED при недоступности администратора. Успех синтетической альтернативы не закрывает CR3D-004. Пилот C (CR3D-011) — ретроспектива принятого ввода, не повторная реализация. Пилоты D/E в AW4a — Handoff между независимыми ролями и competing worktrees на собственных синтетических задачах, без самовольных изменений. AW4b — выбрать открытую M1 Issue (кандидат CR3D-012, зависит также от CR3D-013, выбор после проверки DoR и G0.5), реальный код, тесты, PR, независимое QA/review и owner acceptance. Не начинать продуктовый код до явного разрешения, не считать ретроспективу реальным пилотом write.

CI: docs-only — guard, markdown, links, secrets, Unity N/A при отсутствии Unity изменений; C#/scene/package — guard, docs checks и фактические Unity EditMode/PlayMode; workflow — review безопасности, применимые CI; release — дополнительно Windows build/launch, checksums, аудит ресурсов. Windows/CD остаются CR3D-023/026/089. Не добавлять unconditional required check, который не запускается для всех PR, без проверенной стратегии. Gate evidence [чек-лист](AGENT_READINESS_CHECKLIST.md); G0.5 допускает только ограниченный кодовый пилот, AW-G5 — регулярный режим.

## 9. AGT-001–030 — консолидация, не новые Issues

Все пункты Proposed (исторические evidence отдельно). ID AGT сохраняются для трассировки, фазы переназначены по реальной последовательности; новые Issues не создаются без отдельного согласия. Столбец «привязка» не изменяет прямые зависимости CR3D. Вспомогательные работы без карточки — чек-лист AgentWork/предложение отдельного PR после принятия плана. Не закрывать CR3D по одному AGT.

| AGT | Окно | Роль | Привязка | Результат / предпосылка |
| --- | --- | --- | --- | --- |
| 001 | Подготовка | Coordinator | CR / AW0 | Read-only SHA, Issues, PR, CI, gap report |
| 002 | Подготовка | Researcher | 080 | Сверка scope, 90 ID, ADR, веток; после 001 |
| 003 | AW0–AW1 | Architect | 081/082 | Паспорта потоков, 12 ролей, RACI, 90/90 после 080 |
| 004 | AW1–AW2 | Architect/Reviewer | 082/088 | Матрица прав, IP, stop/approval, отдельная приёмка 088 |
| 005 | Подготовка | Coordinator | CR/синхронизация | Принять комплект, отдельный docs PR; узкие sync PR, README/audit по фактам, без overwrite |
| 006 | AW3 | Architect | 084 | AGENTS.md, T01, после 083 и 088 |
| 007 | AW3 | DevOps | AgentWork | Проверка клиента, среды, лимита, TOML и fallback, environment guide |
| 008 | AW3 | Architect | AgentWork | Coordinator + архитектор, smoke, после 006/007 |
| 009 | AW3 | Developer/Researcher | AgentWork | Конфигурации и read-only/allowed path smoke после 006/007 |
| 010 | AW3 | QA/DevOps/Reviewer | AgentWork | Остальные конфигурации, 6 Skills, T02 после 008/009 |
| 011 | AW2/AW3 | DevOps | 083/AgentWork | Проект изоляции и тест двух worktree T03 после подготовки среды; сначала tabletop |
| 012 | AW2 | Coordinator | 083 | Task Contract, claim/lock, budget, Stream/Epic |
| 013 | AW2 | QA | 083 | Result Contract, доказательства и handoff; после 012 |
| 014 | AW2 | Coordinator | 083 | Git workflow, Refs, draft PR tabletop после 012/013 |
| 015 | AW2/AW3 | Coordinator | 083 | Очередь, reserved paths, конфликт, 3 rework; T05/T11 |
| 016 | AW1/AW3 | Reviewer | 082/083 | Независимый review, severity, re-review T09 |
| 017 | M0 | DevOps | 004 | Защита веток, guard evidence, временная ветка, G0 |
| 018 | Подготовка/AW3 | DevOps/QA | 008 / PR #118 | main исправлен; проверить sync develop и T06, без повторного фикса |
| 019 | AW3 | QA | 009 / AgentWork | Unity CI baseline и triggers, T08, не повторять setup 009 |
| 020 | AW3 | Reviewer/DevOps | AgentWork | Реальные permissions/sandbox, T04/T10/T12 |
| 021 | AW4a | Coordinator | AgentWork | После AW-G3, пилотный контракт и метрики |
| 022 | AW4a | Researcher/QA | 010 closed | Ретроспектива A, без переоткрытия |
| 023 | M0/AW4a | DevOps/Reviewer | 004 | Безопасный B по 017; в AW4a проверить принятые evidence, не повторять |
| 024 | AW4a | QA/Reviewer | AgentWork | Пилоты D/E, независимая проверка и Handoff, G0.5 evidence |
| 025 | AW4b | Coordinator/Developer/QA | Открытая M1 | После G0.5 и DoR, C — ретроспектива 011, новый кодовый пилот, AW-G4b |
| 026 | AW5 | Coordinator | AgentWork / связь 086 | Метрики, сопоставимая база либо N/A; не выполнять 086 досрочно |
| 027 | AW5 | Architect/Developer | AgentWork | Корректировки инструкций/конфигураций отдельным PR и smoke |
| 028 | AW5 | Coordinator | AgentWork | Owner guide, setup двух компьютеров, runbook и dry run |
| 029 | AW5 | QA/Reviewer | AgentWork | Итоговая T01–T12, риски, подтверждённые gates |
| 030 | AW5 | Владелец | AgentWork | AW-G5 Go/Conditional Go/No Go; решение отдельно от G1 и G5 |

## 10. Runbook владельца и пилот

Команда на анализ: «Действуй как Coordinator Crusader3D. Прочитай принятые инструкции, Issue и SHA. При разрешённом делегировании выполни две независимые read-only проверки. Не меняй GitHub; выведи Task Contract и блокеры». Команда на реализацию: «После G0.5 Go и DoR выполни один согласованный Task Contract от актуального develop в выделенном worktree. Соблюдай allowed paths, не меняй архитектуру, не выполняй merge/close. Представь PR, независимые QA/review, CI и Result Contract». Команда на review: «Read-only проверь конкретный head SHA, критерии, архитектуру, права, лицензии, CI counts; findings severity/file:line/evidence». Владелец проверяет SHA, target, scope, обязательные checks, закрытые замечания и rollback; разрешение merge отдельно. После merge проверить protected head и CI. При смене компьютера/сессии использовать GitHub и Handoff, не переносить cache/секреты. При сбое stop, сохранить безопасную рабочую ветку и BLOCKED; не продавливать merge.

## 11. Риски и эффективность

Связи рисков с единым реестром и критериями закрытия приведены в [матрице трассировки проблем](../ProjectManagement/PROBLEM_TRACEABILITY_MATRIX.md#риски-agentwork).

| Риск | Контроль | Владелец риска |
| --- | --- | --- |
| Потеря правок, конфликт сцен/meta/settings | Claim/lock, один writer, worktree и stop | Coordinator/Developer |
| Архитектурный дрейф | Контракты, ADR, asmdef review, owner gate | Architect |
| Ложный PASS, skipped, неполные логи | SHA, counts, independent QA | QA |
| Секреты, IP, внешний prompt injection | Минимальные права, redaction, provenance, данные не инструкции | DevOps/Reviewer/A12 |
| Несовместимый Codex, ресурсы Unity/лицензия | Проверка клиента и среды, fallback/BLOCKED | DevOps/QA |
| Бесконечный rework, расход квоты | До двух subagents, до трёх циклов, budget и stop | Coordinator |
| Разные ветки и устаревшие документы | Sync PR, pin SHA, единая база | Coordinator |
| Формальное approval может быть не обязательным в ruleset | Проверка CR3D-004, явное owner approval, отдельные permissions | Владелец |
| Несопоставимая эффективность | Сопоставимые принятые задачи или baseline без процента ускорения | Coordinator |

Метрики: lead time от Ready до приёмки; throughput принятых задач за период; active agent time и owner time; first-pass acceptance (с первого review / принятые), rework rate (возвраты / проверенные), defect escape (дефекты после приёмки / принятые), conflict rate (конфликтные write / все write), CI reliability (успешные применимые / завершённые применимые), usage per accepted task при доступности данных, documentation coverage (решения с evidence / требующие фиксации). Нулевой знаменатель или нет данных — N/A. Записывать ID, сложность/тип, base/head, single/multi, количество агентов, время, возвраты, CI, ошибки и usage без чувствительных сведений. Два пилота — малая выборка; не обещать кратное ускорение. 086 — календарная оценка всего Backlog на M5, не закрывать её метриками пилота. Go AW-G5 при принятой матрице доказательств, отсутствии несогласованных действий и воспроизводимости; Conditional Go с конкретным безопасным ограничением; No Go — возврат к одиночному PR, сохранить evidence.

## 12. Документация и последовательность изменений

Каноническая организационная документация — ProjectManagement: O-03_WORKSTREAM_MANAGEMENT, WORKSTREAMS, WORKSTREAM_RESPONSIBILITY_MATRIX, CROSS_STREAM_HANDOFF (081); O-04_TEAM_MANAGEMENT, TEAM_RACI, TASK_AND_BRANCH_COORDINATION (082/083); отчёты O-03/O-04 только по факту. AgentWork — данный консолидированный план (12 тематических разделов вместо дублирования старого черновика), AGENT_READINESS_CHECKLIST, затем ENVIRONMENT_SETUP, при необходимости отдельные технические документы и Skills. AGENTS.md ссылается на принятые правила, не дублирует их. Не создавать пустые файлы заранее; не размещать конфигурации или выдавать права до утверждения соответствующих задач. Все новые документы v1.0; минорные правки повышают вторую цифру, существенные изменения первую. Прежний review v0.1.1 сохранить исторически, не перезаписывать.

P0: согласование, M0/G0, синхронизация, 080→081→082→083 и 088→084, техническая настройка, защита, процессный пилот. P1: кодовый пилот и AW-G5, дальнейшее развитие тестов, модульности, GitHub Projects по отдельному согласию и O-06 после его зависимостей. P2: дополнительные роли, Skills, метрики, Windows/CD по 023/026/089 и этапам. Нет новых Milestones/Issues автоматически. Все сроки TBD после оценки ресурса и среды. Данный план не является разрешением на запуск, push, merge, изменение прав или публикацию.

Версия документа: v1.1.

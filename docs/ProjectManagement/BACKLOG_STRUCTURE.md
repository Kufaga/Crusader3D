# Структура Backlog

Статус редакции: CR-2026-002 согласован владельцем и принят в `main` 2026-12-20 через [PR #123](https://github.com/Kufaga/Crusader3D/pull/123), commit `2bbd440`. CR3D-080/O-05 и CR3D-081/O-03 приняты 2026-12-24; CR3D-082 принята 2026-12-25, CR3D-083 принята 2026-12-27, CR3D-088 принята 2026-12-28; CR3D-084 и техническая реализация Hybrid AgentWork требуют отдельного допуска. G0 и остальные условия допуска сохраняются.

Статус: классификация O-01 утверждена в составе Backlog v0.3 через [PR #52](https://github.com/Kufaga/Crusader3D/pull/52); 90 соответствующих Issues зарегистрированы. Классификация M5–M12 утверждена в Roadmap v1.0, GitHub Milestones M5–M12 созданы после принятия PR #120; Epics и Streams записаны в body новых Issues. Каждый ID связан ровно с одним ведущим Epic, Stream и плановым Milestone; вторичные связи описываются зависимостями. Гибкость планирования не отменяет обязательных критериев приёмки.

## Milestones

| Milestone | Назначение | Задач | Gate / результат |
|---|---|---:|---|
| M0 | Repository & Compliance | 10 | Действующие критерии CR3D-001–010; доказательство CR3D-004 и решение о переходе. |
| M1 | Core Prototype | 7 | Проверенный прототип и метрики CR3D-017. |
| M2 | Combat Slice | 6 | Повторяемая боевая встреча и Windows build CR3D-023. |
| M3 | Vertical Slice | 2 | Сквозная миссия, настройки и качество CR3D-025. |
| M4 | Production Readiness | 1 | Аудит CR3D-026, решение о готовности к Alpha; не релиз. |
| M5 | Research & Foundation | 27 | Контракты, решения, оценки и критерии; отдельное согласование O-02–O-08 по порядку. |
| M6 | Resource Toolchain | 14 | Конвертер собственных данных, воспроизводимые тесты CR3D-050. |
| M7 | Level Toolchain | 10 | Viewer и проверенный редакторский импорт на синтетической карте. |
| M8 | Pilot & Validation | 6 | Оригинальная пилотная миссия; согласованные брифы кампаний, отчёт CR3D-064/067. |
| M9 | Campaign A | 1 | Все миссии утверждённого каталога A прошли проверки. |
| M10 | Campaign B | 1 | Все миссии каталога B прошли проверки, переходы между кампаниями работают. |
| M11 | Beta & Hardening | 4 | Регрессия, метрики, инфраструктура и долг приняты. |
| M12 | Release Candidate | 1 | CR3D-070: готовность кандидата; публикация отдельным решением владельца. |
| Итого | | 90 | |

M0–M4 — неизменённые существующие этапы. M5–M12 — утверждённая классификация [Roadmap v1.0](../08_ROADMAP.md). Все 90 Issues назначены 13 GitHub Milestones без сроков, см. [отчёт O-02](O-02_ACCEPTANCE_REPORT.md); CR3D-071/072 имеют разрешение раннего исполнения согласно [Change Request](CR-2026-001_O02_ROADMAP.md). Принятый [CR-2026-002](CR-2026-002_M05_AGENTWORK.md) дополнительно разрешает в M0.5 после G0 только CR3D-080, CR3D-081, CR3D-082, CR3D-083, CR3D-088 и CR3D-084, при DoR и отдельном разрешении. Формальное назначение — M5, учёт один раз. Остальные задачи не получают такого разрешения; реализация остального M5 после G4. Внутри этапа задачи могут идти параллельно при выполненных зависимостях. Переход на следующий milestone требует evidence и явного go/no-go, даже если прямые зависимости уже закрыты. Начатый M1 не означает формальное закрытие M0. Даты и количество миссий не утверждены.

## Управленческое окно M0.5

M0.5 не добавляет Milestone или базовые задачи. Пять потоков, 18 Epics и распределение 90 карточек неизменны. Ведущие роли предложены в [AgentWork](../AgentWork/AGENTWORK_IMPLEMENTATION_PLAN.md) и утверждаются в O-03/O-04. 64 Issues уже имеют Stream в body; 26 первоначальных — отражены в матрице, сохранять их текст и историю. Предлагаемые метки stream:S1–S5 и GitHub Projects требуют отдельного согласия и последующей сверки 90/90, не выполняются этим CR.

## Epics

| ID | Название | Поток | Задач | Карточки |
|---|---|---|---:|---|
| EP-01 | Repository & Compliance | S5 | 8 | CR3D-001, CR3D-002, CR3D-003, CR3D-004, CR3D-005, CR3D-006, CR3D-008, CR3D-009 |
| EP-02 | Core Gameplay | S1 | 6 | CR3D-011, CR3D-012, CR3D-013, CR3D-014, CR3D-015, CR3D-016 |
| EP-03 | Research & Formats | S2 | 10 | CR3D-027, CR3D-028, CR3D-029, CR3D-030, CR3D-031, CR3D-032, CR3D-033, CR3D-034, CR3D-035, CR3D-036 |
| EP-04 | Resource Tools | S2 | 14 | CR3D-037, CR3D-038, CR3D-039, CR3D-040, CR3D-041, CR3D-042, CR3D-043, CR3D-044, CR3D-045, CR3D-046, CR3D-047, CR3D-048, CR3D-049, CR3D-050 |
| EP-05 | Map Viewer | S2 | 3 | CR3D-051, CR3D-052, CR3D-053 |
| EP-06 | Level Builder | S2 | 7 | CR3D-054, CR3D-055, CR3D-056, CR3D-057, CR3D-058, CR3D-059, CR3D-060 |
| EP-07 | Architecture & Contracts | S2 | 6 | CR3D-007, CR3D-073, CR3D-074, CR3D-075, CR3D-076, CR3D-077 |
| EP-08 | Mission Design | S3 | 1 | CR3D-087 |
| EP-09 | Combat & Mission Runtime | S1 | 8 | CR3D-018, CR3D-019, CR3D-020, CR3D-021, CR3D-022, CR3D-024, CR3D-062, CR3D-063 |
| EP-10 | Gameplay Validation | S4 | 6 | CR3D-010, CR3D-017, CR3D-023, CR3D-064, CR3D-067, CR3D-078 |
| EP-11 | Art & Content | S3 | 3 | CR3D-025, CR3D-061, CR3D-079 |
| EP-12 | Campaign A | S3 | 1 | CR3D-065 |
| EP-13 | Campaign B | S3 | 1 | CR3D-066 |
| EP-14 | Regression & Performance | S4 | 2 | CR3D-068, CR3D-069 |
| EP-15 | Release Readiness | S4 | 2 | CR3D-026, CR3D-070 |
| EP-16 | Product & Scope | S5 | 3 | CR3D-071, CR3D-072, CR3D-080 |
| EP-17 | Planning & Collaboration | S5 | 6 | CR3D-081, CR3D-082, CR3D-083, CR3D-084, CR3D-085, CR3D-086 |
| EP-18 | Infrastructure & Compliance | S5 | 3 | CR3D-088, CR3D-089, CR3D-090 |

## Streams

| ID | Поток | Ведущая роль (предложение) | Задач |
|---|---|---|---:|
| S1 | Gameplay & Runtime | Gameplay developer | 14 |
| S2 | Architecture & Tools | Tools / architecture | 40 |
| S3 | Design & Content | Game / level designer | 6 |
| S4 | QA & Release | QA / release engineer | 10 |
| S5 | Project Governance & Infrastructure | Project owner / coordinator | 20 |

Единица учёта — карточка, а не Epic или Stream. Роли не назначаются реальным людям или агентам до решения O-03/O-04. Один человек может совмещать несколько предложенных ролей, но не утверждает собственный merge от имени владельца. Существующие labels и milestones не переименовывать.

## Представления GitHub Projects (предложение)

После утверждения: таблица всех ID, board по состоянию, roadmap по milestone, представления по stream, список blocked и журнал риска. Поля: CR3D-ID, Epic, Stream, Milestone, Priority, Estimate, Status, Dependency, Evidence. Не привязывать сроки до оценки CR3D-086. Проект GitHub Projects в рамках O-01 не создавался; требуется отдельное решение.

Подробности O-02: [план этапов](MILESTONE_PLAN.md), [межэтапные зависимости](MILESTONE_DEPENDENCIES.md).

Версия документа: v2.2.

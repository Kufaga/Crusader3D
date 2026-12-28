# Crusader3D

Независимый 3D-проект на Unity 6 и C#, вдохновлённый динамикой изометрических боевиков. Репозиторий не содержит и не предназначен для распространения оригинальных игровых ресурсов.

- [Комплект проектной документации](docs/00_INDEX.md)
- [Задачи CR3D-001–090](https://github.com/Kufaga/Crusader3D/issues?q=is%3Aissue%20CR3D-%20in%3Atitle)
- [Backlog — 90 базовых задач](BACKLOG.md)
- [O-02: Roadmap v1.0 (закрыта)](docs/ProjectManagement/O-02_ROADMAP_MANAGEMENT.md)
- [O-01: итоговый отчёт об импорте](docs/ProjectManagement/O-01_ACCEPTANCE_REPORT.md)
- [Единый реестр проблем и технического долга](docs/PROJECT_PROBLEMS.md)
- [Матрица трассировки проблем](docs/ProjectManagement/PROBLEM_TRACEABILITY_MATRIX.md)
- [O-05 — приёмка CR3D-080](docs/ProjectManagement/CR3D-080_CONTROL_REPORT.md)
- [Hybrid AgentWork — CR-2026-003](docs/ProjectManagement/CR-2026-003_HYBRID_AGENTWORK.md)
- [M0.5 и AgentWork — CR-2026-002](docs/ProjectManagement/CR-2026-002_M05_AGENTWORK.md)
- [Итоговый отчёт этапа 0](STAGE_0_AUDIT.md)

Исторический снимок после импорта 2026-12-19: 90 Issues (10 закрыты, 80 открыты). Документация расширенного Backlog принята через [PR #52](https://github.com/Kufaga/Crusader3D/pull/52); 64 новые Issues зарегистрированы; на 2026-12-20 все 90 базовых задач распределены по 13 [GitHub Milestones](https://github.com/Kufaga/Crusader3D/milestones), 12 закрыты и 78 открыты. Действующая дорожная карта M0–M4 сохранена; [Roadmap v1.0](docs/08_ROADMAP.md) утверждена владельцем 2026-12-20. [Change Request](docs/ProjectManagement/CR-2026-001_O02_ROADMAP.md) разрешает раннее согласование CR3D-071/072; O-02 закрыта 2026-12-20 после слияния [PR #120](https://github.com/Kufaga/Crusader3D/pull/120), сверки и приёмки CR3D-071/072; [итоговый отчёт](docs/ProjectManagement/O-02_ACCEPTANCE_REPORT.md). G4 остаётся обязательным для реализации M5. На снимке 2026-12-20 в M0 были закрыты 9 из 10 карточек; оставалась открытой [CR3D-004 — защита веток](https://github.com/Kufaga/Crusader3D/issues/5). Unity 6.7 LTS URP-проект находится в `main`, Editor закреплён как `6000.7.0f1`. На [PR #50](https://github.com/Kufaga/Crusader3D/pull/50) [Unity CI](https://github.com/Kufaga/Crusader3D/actions/runs/50305562582) прошёл EditMode 6/6 и PlayMode 1/1; после merge PR #52 успешны [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/50537907301) и [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/50537907275). Только `guard` обязателен для `main` и `develop`. На этом историческом снимке Windows Player build/CD и запрет прямого push ещё не были подтверждены фактической проверкой. [ADR-005](docs/ADR-005_DOTNET_SOLUTION.md) фиксирует решение не создавать отдельную .NET 10 solution без потребителя. Оригинальные игровые ресурсы не загружать.

На 2026-12-28 закрыты 18 из 90 задач, открыты 72 (сверка GitHub Issues). M0 закрыт с решением [G0 GO](STAGE_0_AUDIT.md). CR3D-080/O-05, CR3D-081/O-03, CR3D-082, CR3D-083 и CR3D-088/O-08 приняты; CR3D-084 ожидает отдельного допуска. Техническая реализация Hybrid AgentWork требует собственного разрешения. G0.5 не принят. Состояние M0.5, проблемы и их история ведутся в [реестре](docs/PROJECT_PROBLEMS.md) и [чек-листе AgentWork](docs/AgentWork/AGENT_READINESS_CHECKLIST.md).

Версия документа: v1.5.

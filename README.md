# Crusader3D

Независимый 3D-проект на Unity 6 и C#, вдохновлённый динамикой изометрических боевиков. Репозиторий не содержит и не предназначен для распространения оригинальных игровых ресурсов.

- [Комплект проектной документации v0.2](docs/00_INDEX.md)
- [Задачи CR3D-001–026](https://github.com/Kufaga/Crusader3D/issues?q=is%3Aissue%20CR3D-%20in%3Atitle)
- [Актуальный аудит этапа 0](STAGE_0_AUDIT.md)

Статус на 2026-12-19: в milestone M0 закрыты 9 из 10 карточек; открыта [CR3D-004 — защита веток](https://github.com/Kufaga/Crusader3D/issues/5). Unity 6.7 LTS URP-проект находится в `main`, Editor закреплён как `6000.7.0f1`. На [PR #50](https://github.com/Kufaga/Crusader3D/pull/50) [Unity CI](https://github.com/Kufaga/Crusader3D/actions/runs/50305562582) прошёл EditMode 6/6 и PlayMode 1/1; на текущем `main` успешны [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/50306526843) и [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/50306526872). Только `guard` обязателен для `main` и `develop`. Windows Player build/CD и запрет прямого push пока не подтверждены фактической проверкой. [ADR-005](docs/ADR-005_DOTNET_SOLUTION.md) фиксирует решение не создавать отдельную .NET 10 solution без потребителя. Оригинальные игровые ресурсы не загружать.

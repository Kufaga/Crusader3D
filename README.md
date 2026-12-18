# Crusader3D

Независимый 3D-проект на Unity 6 и C#, вдохновлённый динамикой изометрических боевиков. Репозиторий не содержит и не предназначен для распространения оригинальных игровых ресурсов.

- [Комплект проектной документации v0.2](docs/00_INDEX.md)
- [Задачи CR3D-001–026](https://github.com/Kufaga/Crusader3D/issues?q=is%3Aissue%20CR3D-%20in%3Atitle)
- [Актуальный аудит этапа 0](STAGE_0_AUDIT.md)

Статус на 2026-12-18: этап 0 продолжается. Unity 6.7 LTS URP-проект и Unity CI приняты в `develop` ([PR #40](https://github.com/Kufaga/Crusader3D/pull/40), [PR #44](https://github.com/Kufaga/Crusader3D/pull/44)) и переносятся в `main`. [Unity CI на чистом runner](https://github.com/Kufaga/Crusader3D/actions/runs/50260305091) прошёл EditMode 1/1 и PlayMode 1/1; Windows build не подтверждён. [ADR-005](docs/ADR-005_DOTNET_SOLUTION.md) фиксирует решение не создавать отдельную .NET 10 solution без потребителя. `guard` обязателен для обеих веток; Documentation CI и Unity CI пока не назначены обязательными checks. Оригинальные игровые ресурсы отсутствуют.

# Реестр решений проекта

Версия baseline: commit `1e738e8d1bcf4d9fed28b320be82d008514cc743`.

Реестр не заменяет оригинальные ADR, CR и PR. Историческая дата не реконструируется, если отсутствует в источнике. Accepted означает утверждение решения, Verified — подтверждённую реализацию, Proposed — предложение. NNN в REQ/VER соответствует CR3D-NNN по [реестру требований](REQUIREMENTS_REGISTER.json).

| ID | Контекст и принятое решение | Связь с REQ / CR3D | Кто и когда | Статус / evidence |
|---|---|---|---|---|
| ADR-001 | Unity 6 и C#; фиксировать Editor | 006, 007, 009 | Историческое решение, дата не указана | Accepted; [ADR](../13_RISKS_AND_DECISIONS.md) |
| ADR-002 | URP для прототипа | 006 | Историческое решение, дата не указана | Accepted; [ADR](../13_RISKS_AND_DECISIONS.md) |
| ADR-003 | main/develop и PR | 003, 004 | Историческое решение, дата не указана | Accepted; [ADR](../13_RISKS_AND_DECISIONS.md) |
| ADR-004 | Clean-room, собственные ресурсы | 005, 028, 088 | Историческое решение, дата не указана | Accepted; [ADR](../13_RISKS_AND_DECISIONS.md) |
| ADR-005 | Отдельная .NET 10 solution только при доказанном потребителе | 007, 074 | Согласно [ADR-005](../ADR-005_DOTNET_SOLUTION.md) | Accepted; [Issue #8](https://github.com/Kufaga/Crusader3D/issues/8) |
| O-01 | Backlog 26 → 90 без потери истории | 002, 080 | Владелец; 2026-12-20 закрытие | Verified; [PR #117](https://github.com/Kufaga/Crusader3D/pull/117), [отчёт](O-01_ACCEPTANCE_REPORT.md) |
| CR-2026-001 | Roadmap v1.0, долгосрочное направление и зависимость 071 | 071, 072 | Владелец; 2026-12-20 | Verified; [PR #120](https://github.com/Kufaga/Crusader3D/pull/120), [отчёт](O-02_ACCEPTANCE_REPORT.md) |
| CR-2026-002 | Раннее окно M0.5, 6 существующих карточек | 080, 081, 082, 083, 088, 084 | Владелец; 2026-12-20 | Accepted; [PR #123](https://github.com/Kufaga/Crusader3D/pull/123), [CR](CR-2026-002_M05_AGENTWORK.md) |
| ENV-R01 | Принять риск исторических недоступных копий, не заявляя их восстановление | 080, 084 (контекст допуска) | Владелец; 2026-12-22 | Accepted; [PR #137](https://github.com/Kufaga/Crusader3D/pull/137) фиксирует решение, документация пока на review |
| CR3D-080 | Пообъектная трассировка и контрольный сценарий | 080 | Владелец разрешил исполнение 2026-12-22; приёмка ожидается | Proposed для приёмки результата; [Issue #60](https://github.com/Kufaga/Crusader3D/issues/60), [отчёт](CR3D-080_CONTROL_REPORT.md) |

На этой редакции замены решений не установлены; ни одна историческая запись не удалена. При замене добавить новую строку и ссылку на заменённый ID. Для новых решений фиксировать инициатора, варианты, исходный baseline, последствия, затронутые REQ/CR3D/VER, дату и явное решение владельца, PR/SHA, evidence и статус по [регламенту](CHANGE_MANAGEMENT.md).

Версия документа: v1.0.

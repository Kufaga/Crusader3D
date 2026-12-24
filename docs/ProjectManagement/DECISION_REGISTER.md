# Реестр решений проекта

Первичный снимок требований: commit `1e738e8d1bcf4d9fed28b320be82d008514cc743`. Реестр решений дополнен по состоянию на 2026-12-24, main после #138 `e6e512cd4a51fb339638dd5ba0b7ccc3035e4f68`.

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
| ENV-R01 | Историческое принятие риска недоступных копий на дату решения; последующая проверка Windows не изменяет историю | 080, 084 (контекст допуска) | Владелец; 2026-12-22 | Accepted; [PR #137](https://github.com/Kufaga/Crusader3D/pull/137) сохранил решение, закрыт без merge; результаты повторной проверки приняты через [PR #139](https://github.com/Kufaga/Crusader3D/pull/139), [аудит](../AgentWork/LOCAL_ENVIRONMENT_AUDIT.md) |
| CR-2026-003 | Гибридная целевая модель; правила выбора среды, Handoff/worktrees, HYB-01–10 в G0.5; без новых Issues или зависимостей | 080, 081, 082, 083, 088, 084 (контекст; существующие REQ/VER) | Владелец; 2026-12-24 | Accepted (документация); [PR #143](https://github.com/Kufaga/Crusader3D/pull/143), main `a31eb5c`, [PR #144](https://github.com/Kufaga/Crusader3D/pull/144), [явное решение](https://github.com/Kufaga/Crusader3D/pull/143#issuecomment-8032956850); техническая реализация и G0.5 не приняты |
| CR3D-080 | Пообъектная трассировка и контрольные сценарии; закрытие O-05 | 080 | Владелец разрешил исполнение 2026-12-22 и принял результат 2026-12-24 | Verified; [PR #138](https://github.com/Kufaga/Crusader3D/pull/138), main `e6e512c`, [Issue #60 и протокол](https://github.com/Kufaga/Crusader3D/issues/60#issuecomment-8033452970), [отчёт](CR3D-080_CONTROL_REPORT.md); не разрешает 081/Hybrid technical |

CR-2026-003 дополняет CR-2026-002, не заменяя его. Статус Proposed в исходном CR-2026-003 отражает снимок до merge; текущий статус документационного решения определяется явным решением владельца и фактом PR #143. Verified для технического внедрения не ставить. На этой редакции замены решений не установлены; ни одна историческая запись не удалена. При замене добавить новую строку и ссылку на заменённый ID. Для новых решений фиксировать инициатора, варианты, исходный baseline, последствия, затронутые REQ/CR3D/VER, дату и явное решение владельца, PR/SHA, evidence и статус по [регламенту](CHANGE_MANAGEMENT.md).

Версия документа: v1.2.

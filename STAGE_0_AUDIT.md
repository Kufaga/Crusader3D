# Аудит готовности этапа 0 — актуальный снимок

Дата проверки: 2026-12-16. Репозиторий: [Kufaga/Crusader3D](https://github.com/Kufaga/Crusader3D). Ветки на момент проверки: `main` — `04417776032d140ac95921e4d7d88deac8d3f5b0`, `develop` — `bbb2e4888ada435a9fa45df2945fcaab77db09d6`.

Этот документ закрывает **шаг 0 — актуализацию исходного аудита**, но не объявляет завершённым весь **Этап 0 / M0**. Статусы ниже относятся к проверенному состоянию GitHub, а не к содержимому открытого draft PR #1.

## Резюме

Репозиторий публичный, ветка по умолчанию — `main`. Документация v0.2 (14 файлов), утверждённый Backlog CR3D-001–026 и Issue Forms находятся в `main`. Создана `develop`, а для обеих веток действуют базовые rulesets. Карточки [CR3D-001](https://github.com/Kufaga/Crusader3D/issues/2), [CR3D-002](https://github.com/Kufaga/Crusader3D/issues/3) и [CR3D-003](https://github.com/Kufaga/Crusader3D/issues/4) закрыты. [CR3D-004](https://github.com/Kufaga/Crusader3D/issues/5) и остальные задачи M0 пока открыты: всего в M0 — 3 закрытые и 7 открытых Issues.

Открытый [draft PR #1](https://github.com/Kufaga/Crusader3D/pull/1) содержит более широкий repository bootstrap и старую версию этого отчёта. Его не следует сливать целиком без отдельной сверки: часть изменений уже принята узкими PR, а часть ещё не проверена.

## Проверка 15 задач этапа 0

| № | Задача | Статус | Подтверждение / следующий шаг |
|---:|---|---|---|
| 1 | Репозиторий и доступ | Выполнено для аудита | Репозиторий публичный; default branch — `main`. Чтение API и согласованные PR/merge доступны. |
| 2 | История и ветки | Частично | `main` и `develop` существуют. PR #28, #30 и #31 слиты в `main`, PR #29 — в `develop`; draft PR #1 остаётся открытым. Историю и его пересекающиеся изменения нужно учитывать до новых слияний. |
| 3 | Документация v0.2 (14 файлов) | Выполнено | `docs/00_INDEX.md`–`docs/13_RISKS_AND_DECISIONS.md` находятся в `main` после [PR #28](https://github.com/Kufaga/Crusader3D/pull/28); CR3D-001 закрыта. |
| 4 | Backlog CR3D-001–026 | Выполнено | Утверждённый `BACKLOG.md` находится в `main` после [PR #30](https://github.com/Kufaga/Crusader3D/pull/30); проверены 26 уникальных карточек и 26 разделов критериев приёмки. |
| 5 | GitHub Issues, labels и Issue Forms | Выполнено | Созданы 26 Issues CR3D-001–026 и 31 проектное label. Формы Bug/Feature слиты в default branch через [PR #31](https://github.com/Kufaga/Crusader3D/pull/31) и отображаются в выборе новой Issue; CR3D-002 закрыта. |
| 6 | GitHub Milestones | Выполнено | M0–M4 назначены всем 26 Issues с распределением 10 / 7 / 6 / 2 / 1. Даты не назначены без оценки. |
| 7 | PR/Issue workflow | Частично как bootstrap | `develop`, `CONTRIBUTING.md`, PR template и Issue Forms есть после [PR #29](https://github.com/Kufaga/Crusader3D/pull/29); CR3D-003 закрыта. `CONTRIBUTING.md` и PR template пока находятся в `develop`, но не в default branch `main`, поэтому их доступность для новых PR из `main` отдельно не подтверждена. |
| 8 | Branch protection / rulesets | Частично | Активны rulesets для [`main`](https://github.com/Kufaga/Crusader3D/rules/29668146) и [`develop`](https://github.com/Kufaga/Crusader3D/rules/29668199): PR обязателен, обсуждения должны быть разрешены, deletion и non-fast-forward запрещены. Обязательных status checks нет, approvals = 0, bypass list пуст. Безопасный отрицательный тест прямого изменения не выполнен; CR3D-004 открыта. |
| 9 | `.gitignore` | Не принято в основные ветки | Файл есть только в ветке draft PR #1; в деревьях `main` и `develop` отсутствует. Нужен отдельный проверенный PR без перезаписи чужих изменений. |
| 10 | Git LFS / `.gitattributes` | Не принято / не проверено | Правила `.gitattributes` есть в draft PR #1, но отсутствуют в `main` и `develop`. Проверки на разрешённом тестовом asset и аудита LFS-объектов не проведено. |
| 11 | Политика ресурсов и IP | Частично | [Политика](docs/12_ASSET_AND_IP_POLICY.md) находится в `main`; в проверенных текущих деревьях `main`/`develop` нет игровых ресурсов. Полная проверка Git history, LFS и CI artifacts не завершена; оригинальные игровые ресурсы добавлять нельзя. |
| 12 | .NET 10 solution | Не выполнено | В текущих деревьях `main`/`develop` нет solution/`global.json`; [CR3D-007](https://github.com/Kufaga/Crusader3D/issues/8) открыта. Сначала требуется решение о необходимости отдельной solution и её составе; сборку .NET 10 нельзя объявлять проверенной. |
| 13 | Unity 6 URP project | Не выполнено | В текущих деревьях `main`/`develop` нет `Assets`, `Packages`, `ProjectSettings`; [CR3D-006](https://github.com/Kufaga/Crusader3D/issues/7) открыта. Точная версия Editor и успешное открытие проекта не подтверждены. |
| 14 | CI/CD | Частично, не действует в основных ветках | На head draft PR #1 Documentation CI и Repository Guard завершились успешно, Unity CI — ошибкой; это не подтверждает Unity tests. Workflow-файлы находятся только в ветке PR #1: в `main` и `develop` каталога `.github/workflows` нет. [CR3D-008](https://github.com/Kufaga/Crusader3D/issues/9) и [CR3D-009](https://github.com/Kufaga/Crusader3D/issues/10) открыты. |
| 15 | Критерии перехода к этапу 1 | Не выполнено | См. условия ниже; закрытие шагов 0–4 не эквивалентно готовности всего M0. |

## Блокеры и критерии перехода к этапу 1

1. Завершить оставшиеся Issues M0 по их критериям, включая CR3D-004–010. Не считать включённые rulesets полностью проверенной защитой до согласования checks/review и безопасного отрицательного теста.
2. Принять и проверить `.gitignore`, `.gitattributes`/LFS и нужные repository/workflow-файлы отдельными узкими PR; не сливать draft PR #1 целиком без повторной сверки.
3. Зафиксировать точную поддерживаемую версию Unity 6, создать настоящий URP-проект этой версией Editor и проверить его открытие; не создавать файлы Unity по догадке.
4. Принять решение по отдельной .NET 10 solution; если она нужна — создать и воспроизводимо собрать её с подтверждённым SDK.
5. Получить фактически успешные Docs/Guard checks в принятом workflow и реально запущенные Unity EditMode/PlayMode tests. Ожидаемый fail/skipped preflight не является зелёным Unity CI. Windows build проверять по согласованному scope этапа.
6. Подтвердить отсутствие секретов, Unity cache/build output и оригинальных игровых ресурсов в принимаемых изменениях; провести необходимый аудит Git history, LFS и CI artifacts.
7. Зафиксировать проверяемое решение о готовности M0, включая открытые риски и результаты проверок, прежде чем начинать M1.

## Метод и границы проверки

Проверены GitHub API: свойства репозитория, heads и деревья `main`/`develop`, Issues и Milestones, labels, PR #1/#28–31, rulesets, а также результаты workflow на head PR #1. Отображение Bug/Feature проверено в GitHub UI. Полный отрицательный тест branch protection, локальные Unity/.NET сборки и полное сканирование всей истории/LFS/artifacts в этот аудит не входили. Непроверенное не отмечено готовым.

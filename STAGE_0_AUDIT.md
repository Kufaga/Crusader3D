# Аудит готовности этапа 0 — снимок на 2026-12-19

Репозиторий: [Kufaga/Crusader3D](https://github.com/Kufaga/Crusader3D). Проверенные heads до этого обновления: `main` — [`f9ce0cf`](https://github.com/Kufaga/Crusader3D/commit/f9ce0cf788b7ccac2e4973c872c5cb87dbb74cdb), `develop` — [`5deedd7`](https://github.com/Kufaga/Crusader3D/commit/5deedd7673224e77e0d40d0c7f0811a6a8bda4b3). Это снимок состояния, а не утверждение о будущем результате PR с этой актуализацией.

## Резюме

Репозиторий публичный, default branch — `main`. Документация v0.2 (14 файлов), Backlog CR3D-001–026, Issues и Milestones M0–M4 приняты. Из десяти карточек M0 закрыты девять; открыта только [CR3D-004 — защита веток](https://github.com/Kufaga/Crusader3D/issues/5). Работа M1 уже началась: [CR3D-011 — слой ввода](https://github.com/Kufaga/Crusader3D/issues/12) закрыта, но это не означает формального закрытия M0.

Unity 6.7 LTS URP-проект находится в `main`; версия Editor закреплена как `6000.7.0f1`. На [PR #50](https://github.com/Kufaga/Crusader3D/pull/50) [Unity CI](https://github.com/Kufaga/Crusader3D/actions/runs/50305562582) прошёл EditMode 6/6 и PlayMode 1/1. На текущем head `main` успешны [Repository Guard](https://github.com/Kufaga/Crusader3D/actions/runs/50306526843) и [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/50306526872). Только `guard` является обязательным check в действующих rulesets; Windows Player build и CD не подтверждены.

Открытый [draft PR #1](https://github.com/Kufaga/Crusader3D/pull/1) — широкий устаревший bootstrap, пересекающийся с уже принятыми изменениями. Не сливать целиком без отдельной сверки; закрытие или переработка этого PR — отдельная уборка, а не доказательство завершения M0.

## Проверка 15 задач этапа 0

| № | Задача | Статус на 2026-12-19 | Подтверждение / остаток |
|---:|---|---|---|
| 1 | Репозиторий и доступ | Выполнено для аудита | Репозиторий публичный, default branch — `main`; согласованные PR и merge доступны. |
| 2 | История и ветки | Основные ветки готовы; уборка открыта | `main` и `develop` существуют и защищены. Draft PR #1 остаётся открытым и устаревшим; его нельзя считать частью основных веток. |
| 3 | Документация v0.2 (14 файлов) | Выполнено | `docs/00_INDEX.md`–`docs/13_RISKS_AND_DECISIONS.md` есть в `main`; [CR3D-001](https://github.com/Kufaga/Crusader3D/issues/2) закрыта. |
| 4 | Backlog CR3D-001–026 | Выполнено | Утверждённый `BACKLOG.md` в `main`; 26 карточек импортированы в Issues. |
| 5 | GitHub Issues, labels и Issue Forms | Выполнено | Bug/Feature формы и PR template есть в default branch; [CR3D-002](https://github.com/Kufaga/Crusader3D/issues/3) закрыта. |
| 6 | GitHub Milestones | Выполнено | M0–M4 заведены и связаны с карточками; даты без оценки команды не выставлены. |
| 7 | PR/Issue workflow | Выполнено для M0 | `CONTRIBUTING.md`, PR template и [политика ветвления](docs/10_GITHUB_WORKFLOW.md) есть в `main`; [CR3D-003](https://github.com/Kufaga/Crusader3D/issues/4) закрыта. |
| 8 | Branch protection / rulesets | Частично | Активны [main](https://github.com/Kufaga/Crusader3D/rules/29668146) и [develop](https://github.com/Kufaga/Crusader3D/rules/29668199): PR, закрытие обсуждений, запрет deletion/non-fast-forward, обязательный `guard`, bypass list пуст, approvals = 0. [Тестовый PR #39](https://github.com/Kufaga/Crusader3D/pull/39) без draft показал падение `guard` и `mergeable_state: blocked`; прямой push безопасно не проверен. [CR3D-004](https://github.com/Kufaga/Crusader3D/issues/5) открыта. |
| 9 | `.gitignore` | Выполнено | Unity cache/build, локальные секреты и известные каталоги исходных данных игнорируются; `.meta` не игнорируется. Guard проходит. |
| 10 | Git LFS / `.gitattributes` | Конфигурация принята | Настроены `*.psd`, `*.blend`, `*.fbx`, `*.wav`, `*.flac`, `*.mp4`; фактическая передача разрешённого LFS-объекта не проверена и не входила в критерии [CR3D-005](https://github.com/Kufaga/Crusader3D/issues/6). |
| 11 | Политика ресурсов и IP | Политика принята; расширенный аудит не завершён | [Политика](docs/12_ASSET_AND_IP_POLICY.md) и [реестр происхождения](docs/ASSET_PROVENANCE.md) в `main`. В текущем tracked tree нет известных запрещённых каталогов; полный аудит истории, LFS-объектов и CI-артефактов не заявляется. Оригинальные игровые ресурсы добавлять нельзя. |
| 12 | .NET 10 solution | Решение принято: не создавать | [ADR-005](docs/ADR-005_DOTNET_SOLUTION.md) и закрытая [CR3D-007](https://github.com/Kufaga/Crusader3D/issues/8) фиксируют Unity-only для M0. Отсутствие `.sln`/`global.json` намеренно; `dotnet build/test` не заявляются. |
| 13 | Unity 6 URP project | Выполнено | [CR3D-006](https://github.com/Kufaga/Crusader3D/issues/7) закрыта; `Assets`, `Packages`, `ProjectSettings` и `.meta` в `main`. Editor `6000.7.0f1`; ручной прогон сцены ввода в Editor [подтверждён](https://github.com/Kufaga/Crusader3D/issues/12#issuecomment-7852671442). |
| 14 | CI/CD | Проверки M0 работают; build/CD позже | В `main` есть Guard, Documentation CI и Unity CI. На PR #50 Unity CI прошёл EditMode 6/6 и PlayMode 1/1; на текущем `main` успешны Guard и Documentation CI. Windows x64 build/CD отсутствуют, фактический Player не проверен. [CR3D-008](https://github.com/Kufaga/Crusader3D/issues/9) и [CR3D-009](https://github.com/Kufaga/Crusader3D/issues/10) закрыты. |
| 15 | Формальная готовность M0 → M1 | Не подтверждена | 9/10 карточек M0 закрыты; нужен остаток CR3D-004 и решение владельца о закрытии M0. Работа M1 уже ведётся отдельно. |

## Что требуется для формального закрытия M0

1. Завершить [CR3D-004](https://github.com/Kufaga/Crusader3D/issues/5): безопасно подтвердить запрет прямого push на отдельной временной ветке с эквивалентным активным ruleset, сопоставить его с действующими правилами `main`/`develop`, записать отказ и неизменный SHA. Прямой пробный push в основные ветки не выполнять. Если эквивалентный тест недоступен, отдельно согласовать и документировать иной критерий приёмки; не отмечать прямой push проверенным без опыта.
2. Зафиксировать итоговую приёмку M0 после проверки карточек и остаточных рисков. Устаревший draft PR #1 разбирать отдельно, без слияния целиком.
3. Сохранять границы доказательств: Windows Player build/CD относятся к последующим задачам, фактические FPS/input latency — к [CR3D-017](https://github.com/Kufaga/Crusader3D/issues/18) и [CR3D-026](https://github.com/Kufaga/Crusader3D/issues/27). Отсутствие оригинальных ресурсов в текущем дереве не равно полному аудиту истории.

## Метод и границы

Проверены GitHub API: heads `main`/`develop`, состояния и чек-листы CR3D-001–010, активные rulesets, PR #1/#39/#50, tracked tree `main`, конфигурация проекта и workflows, результаты Actions по указанным ссылкам. На PR #50 EditMode содержит пять тестов ввода и один базовый smoke test; PlayMode — один smoke test. Unity CI запускается для PR с изменениями Unity и для push в `develop`, но не для обычного push в `main`; поэтому результат PR не подменяется утверждением о post-merge Unity run на `main`. Отдельная Windows-сборка, фактический LFS transfer, полный аудит истории и тест прямого push в основные ветки в эту проверку не входили.

# Аудит готовности этапа 0 — актуальный снимок

Дата проверки: 2026-12-16. Репозиторий: [Kufaga/Crusader3D](https://github.com/Kufaga/Crusader3D). Проверенные heads до этого обновления: `main` — `60b0c8bd8ed867868b3c4757a676e72ae39670c7`, `develop` — `263f94a6137c723dd010ab0274dd88ec299dae80`.

Этот документ отражает фактическое состояние GitHub. Закрытые шаги подготовки не означают, что весь Этап 0 / M0 завершён. Открытый [draft PR #1](https://github.com/Kufaga/Crusader3D/pull/1) содержит более широкий и частично устаревший bootstrap; его нельзя считать частью основных веток или сливать целиком без отдельной сверки.

## Резюме

Репозиторий публичный; default branch — `main`. Документация v0.2 (14 файлов), Backlog CR3D-001–026, Issues и Milestones M0–M4 приняты. Из десяти задач M0 закрыты CR3D-001, 002, 003 и 005; открыты CR3D-004, 006, 007, 008, 009 и 010. `.gitignore`, `.gitattributes`, политика происхождения материалов и Repository Guard есть в `main` и `develop`. Для обеих веток действуют rulesets с обязательным успешным check `guard` от GitHub Actions. Это не подтверждает работоспособность Documentation CI или Unity CI.

## Проверка 15 задач этапа 0

| № | Задача | Статус | Подтверждение / следующий шаг |
|---:|---|---|---|
| 1 | Репозиторий и доступ | Выполнено для аудита | Репозиторий публичный; default branch — `main`; чтение GitHub API и согласованные PR/merge доступны. |
| 2 | История и ветки | Частично | `main` и `develop` существуют. Bootstrap принят узкими PR; draft PR #1 открыт и пересекается с уже принятыми файлами. Перед любым новым merge сравнить diff с текущими ветками. |
| 3 | Документация v0.2 (14 файлов) | Выполнено | `docs/00_INDEX.md`–`docs/13_RISKS_AND_DECISIONS.md` есть в `main`; [CR3D-001](https://github.com/Kufaga/Crusader3D/issues/2) закрыта. |
| 4 | Backlog CR3D-001–026 | Выполнено | Утверждённый `BACKLOG.md` есть в `main`; 26 карточек импортированы в Issues. |
| 5 | GitHub Issues, labels и Issue Forms | Выполнено | Созданы 26 Issues и проектные labels; формы Bug/Feature есть в default branch; [CR3D-002](https://github.com/Kufaga/Crusader3D/issues/3) закрыта. |
| 6 | GitHub Milestones | Выполнено | M0–M4 назначены Issues; даты без оценки команды не выставлены. |
| 7 | PR/Issue workflow | Частично как bootstrap | `develop` создана, PR workflow утверждён; [CR3D-003](https://github.com/Kufaga/Crusader3D/issues/4) закрыта. `CONTRIBUTING.md` и PR template есть в `develop`, но не в default branch `main`; их доступность для новых PR из `main` отдельно не подтверждена. |
| 8 | Branch protection / rulesets | Частично | Активны [main](https://github.com/Kufaga/Crusader3D/rules/29668146) и [develop](https://github.com/Kufaga/Crusader3D/rules/29668199): PR, разрешение обсуждений, запрет deletion/force push и обязательный `guard` от GitHub Actions. Approvals = 0, bypass list пуст. Безопасный отрицательный тест прямого изменения не выполнен; [CR3D-004](https://github.com/Kufaga/Crusader3D/issues/5) открыта. |
| 9 | `.gitignore` | Выполнено | Файл присутствует в обеих ветках после [PR #33](https://github.com/Kufaga/Crusader3D/pull/33) и [PR #34](https://github.com/Kufaga/Crusader3D/pull/34). Guard проверяет игнорирование Unity cache, `.env.local` и архива, а также доступность `.meta` и `.csproj`; последние runs успешны. |
| 10 | Git LFS / `.gitattributes` | Конфигурация принята | В обеих ветках настроены согласованные `*.psd`, `*.blend`, `*.fbx`, `*.wav`, `*.flac`, `*.mp4`; Guard проверяет `filter=lfs` и запускает `git lfs track/ls-files`. Фактическая передача разрешённого LFS-объекта отдельно не проверена; это не блокировало закрытие [CR3D-005](https://github.com/Kufaga/Crusader3D/issues/6) по принятым критериям. |
| 11 | Политика ресурсов и IP | Выполнено в рамках CR3D-005; расширенный аудит открыт | [Политика](docs/12_ASSET_AND_IP_POLICY.md) и [реестр происхождения](docs/ASSET_PROVENANCE.md) есть в основных ветках. Guard проверяет запрещённый контрольный путь. Полный аудит всей Git history, LFS-объектов и CI artifacts не завершён; оригинальные игровые ресурсы добавлять нельзя. |
| 12 | .NET 10 solution | Не выполнено | В основных ветках нет solution/`global.json`; [CR3D-007](https://github.com/Kufaga/Crusader3D/issues/8) открыта. Нужны решение о составе, подтверждённый SDK и воспроизводимая сборка, если solution необходима. |
| 13 | Unity 6 URP project | Не выполнено | В основных ветках нет полного `Assets`/`Packages`/`ProjectSettings`; [CR3D-006](https://github.com/Kufaga/Crusader3D/issues/7) открыта. Точная версия Editor и успешное открытие проекта не подтверждены. |
| 14 | CI/CD | Частично | Единственный workflow в `main` и `develop` — `.github/workflows/repository-guard.yml`. [Guard main](https://github.com/Kufaga/Crusader3D/actions/runs/49745335923) и [Guard develop](https://github.com/Kufaga/Crusader3D/actions/runs/49744171292) завершились успешно и стали обязательными. Documentation CI успешно запускался только на draft PR #1; относительные ссылки и secret scan не приняты в основных ветках. Unity CI в PR #1 завершается ошибкой; Unity tests не выполнялись и не подтверждены. Windows build/CD отсутствуют. [CR3D-008](https://github.com/Kufaga/Crusader3D/issues/9) и [CR3D-009](https://github.com/Kufaga/Crusader3D/issues/10) открыты. |
| 15 | Критерии перехода к этапу 1 | Не выполнено | Остальные задачи M0 и перечисленные ниже проверки ещё нужны. |

## Что требуется до этапа 1

1. Завершить открытые задачи M0 по их критериям, в том числе безопасный отрицательный тест защиты веток и решение по review/approval.
2. Принять в отдельных проверяемых PR Documentation CI: Markdownlint, проверку относительных ссылок, secret scanner и задокументированные локальные команды. Guard уже принят и обязателен; Unity CI обязательным check не назначать до успешных реальных тестов.
3. Подтвердить точную версию Unity 6, создать настоящий URP-проект в Editor и проверить открытие. Затем настроить лицензию, запустить EditMode и PlayMode tests с ненулевым числом тестов, проверить logs/artifacts и зелёный run из чистого checkout.
4. Решить, нужна ли отдельная .NET 10 solution; если да — создать её штатным SDK и проверить сборку. Не придумывать форматы Unity или .NET.
5. Проверить отсутствие секретов, Unity cache/build output и оригинальных игровых ресурсов в принимаемых изменениях; провести необходимый расширенный аудит history/LFS/artifacts и зафиксировать остаточные риски.
6. Принять проверяемое решение о готовности M0. До этого переход к M1 не подтверждён.

## Метод и границы

Проверены GitHub API: деревья `main` и `develop`, heads, Issues M0, rulesets, файлы `.gitignore`/`.gitattributes`/Guard, список workflow runs и draft PR #1. Запуски Guard на обоих heads успешны; rulesets после сохранения содержат `required_status_checks: [{context: "guard", integration_id: 15368}]`. Локальные Unity/.NET сборки, полноценные Unity tests, LFS transfer и полный аудит history/artifacts в эту актуализацию не входили. Непроверенное не отмечено готовым.

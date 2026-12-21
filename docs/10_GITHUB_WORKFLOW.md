# GitHub workflow

## Постоянные ветки

- `main` — стабильное, проверенное состояние; прямые push запрещены после включения защиты;
- `develop` — интеграционная ветка следующего milestone;
- `feature/<issue>-<slug>` — функциональность и документация;
- `fix/<issue>-<slug>` — исправления;
- `hotfix/<issue>-<slug>` — срочное исправление от `main`;
- `codex/<issue>-<slug>` — рабочая ветка автоматизированного участника, подчиняется тем же правилам PR.

Пока команда мала, документационный PR может идти напрямую из feature-ветки в `main`. После появления Unity-кода обычная цель feature PR — `develop`, а release PR — `develop` → `main`.

## Рабочий процесс

1. Создать Issue с критериями приёмки и назначить Milestone.
2. Создать ветку от актуальной целевой ветки.
3. Делать небольшие атомарные commits: `docs:`, `feat:`, `fix:`, `test:`, `ci:`, `chore:`.
4. Открыть draft PR заранее: для промежуточного PR в `develop` использовать `Refs #<issue>`; `Closes #<issue>` — после фактической приёмки результата.
5. Дождаться CI, review и устранить замечания.
6. Использовать Squash merge; удалить feature-ветку после merge.

## Защита веток

### Действующая конфигурация этапа 0 (2026-12-16)

Для [`main`](https://github.com/Kufaga/Crusader3D/rules/29668146) и [`develop`](https://github.com/Kufaga/Crusader3D/rules/29668199) активны отдельные GitHub rulesets. Оба требуют PR, разрешения всех review threads и успешного GitHub Actions check `guard`; удаление и non-fast-forward/force push запрещены. Список bypass actors пуст; API возвращает `current_user_can_bypass: never`. Это подтверждено чтением rulesets и состоянием `protected: true` обеих веток, но отрицательный тест прямого изменения защищённых веток ещё не проведён.

Текущая настройка `required_approving_review_count: 0` не означает автоматического согласия на merge. При отсутствии второго ревьюера владелец проекта даёт отдельное явное согласие в рабочем процессе; PR объединяется только после него. Формальный GitHub approval станет обязательным после появления уполномоченного независимого ревьюера. Исключения из правил для владельца или автоматизации не назначены.

`guard` — единственная обязательная проверка в rulesets. На текущем head `main` успешны [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/50306526843) и [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/50306526872); на [PR #50](https://github.com/Kufaga/Crusader3D/pull/50) [Unity CI](https://github.com/Kufaga/Crusader3D/actions/runs/50305562582) прошёл EditMode 6/6 и PlayMode 1/1. Documentation CI и Unity CI пока не включены в required checks; Unity CI не запускается на обычный push в `main`. Параметр strict/up-to-date для checks сейчас выключен, поэтому GitHub не требует обновлять PR-ветку перед merge. Для release policy планируется включить strict и минимум 1 approval после появления ревьюера и проверки устойчивости CI; это не описание действующей защиты.

На [тестовом PR #39](https://github.com/Kufaga/Crusader3D/pull/39) синтетический текстовый файл в запрещённом пути вызвал ожидаемый отказ `guard`; PR закрыт без merge. Для проверки PR временно вывели из draft: [guard run](https://github.com/Kufaga/Crusader3D/actions/runs/50385298953) завершился ошибкой на запрещённом пути, а GitHub API показал `mergeable_state: blocked`. Затем PR закрыли без merge, SHA `main` не изменился.

2026-12-21 GitHub отклонил прямой push на временной ветке с эквивалентными правилами. Код `GH013` подтвердил требование PR, SHA сохранился. Ветка и временный Ruleset удалены, CR3D-004 закрыта ([протокол #5](https://github.com/Kufaga/Crusader3D/issues/5#issuecomment-7925279709)). Для повторной проверки требуется разрешение владельца. Тестовые push в `main` и `develop` запрещены.

## Issues и Milestones

Issue описывает проверяемый результат, а не общую тему. Рекомендуемые labels: `type:feature`, `type:bug`, `type:documentation`, `area:*`, `priority:*`, `blocked`, `legal-review`. Milestone соответствует этапу из дорожной карты.

## Версии

Релиз из `main` получает аннотированный tag `vMAJOR.MINOR.PATCH`, release notes и CI-артефакты. Сборки из `develop` являются prerelease и не считаются стабильными.


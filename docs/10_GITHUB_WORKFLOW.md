# GitHub workflow

## Постоянные ветки

- `main` — стабильное, проверенное состояние; прямые push запрещены после включения защиты;
- `develop` — интеграционная ветка следующего milestone;
- `feature/<issue>-<slug>` — функциональность и документация;
- `fix/<issue>-<slug>` — исправления;
- `hotfix/<issue>-<slug>` — срочное исправление от `main`.

Пока команда мала, документационный PR может идти напрямую из feature-ветки в `main`. После появления Unity-кода обычная цель feature PR — `develop`, а release PR — `develop` → `main`.

## Рабочий процесс

1. Создать Issue с критериями приёмки и назначить Milestone.
2. Создать ветку от актуальной целевой ветки.
3. Делать небольшие атомарные commits: `docs:`, `feat:`, `fix:`, `test:`, `ci:`, `chore:`.
4. Открыть draft PR заранее, связать `Closes #<issue>`.
5. Дождаться CI, review и устранить замечания.
6. Использовать Squash merge; удалить feature-ветку после merge.

## Защита веток

Для `main`: PR обязателен, минимум 1 approval, required status checks, запрет force push/deletion, conversation resolution, запрет merge при отставании ветки. Для `develop`: PR и status checks обязательны; approval можно смягчить для одиночной разработки.

## Issues и Milestones

Issue описывает проверяемый результат, а не общую тему. Рекомендуемые labels: `type:feature`, `type:bug`, `type:documentation`, `area:*`, `priority:*`, `blocked`, `legal-review`. Milestone соответствует этапу из дорожной карты.

## Версии

Релиз из `main` получает аннотированный tag `vMAJOR.MINOR.PATCH`, release notes и CI-артефакты. Сборки из `develop` являются prerelease и не считаются стабильными.


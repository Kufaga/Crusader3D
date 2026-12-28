# Crusader3D — инструкции для агентов

## 1. Контекст и источники

Crusader3D — самостоятельный оригинальный 3D-экшен на Unity 6, C# и URP. Сохраняй принятые границы MVP, архитектуру и M0–M4. Используй только собственные, синтетические и разрешённые для самостоятельного использования материалы.

Перед задачей сверяй применимые канонические источники:

- [Видение продукта](docs/01_PRODUCT_VISION.md), [Scope](docs/02_SCOPE.md), [Roadmap](docs/08_ROADMAP.md) и [Backlog](BACKLOG.md).
- [Архитектура](docs/05_ARCHITECTURE.md), [ADR-005](docs/ADR-005_DOTNET_SOLUTION.md), [риски и решения](docs/13_RISKS_AND_DECISIONS.md), [реестр решений](docs/ProjectManagement/DECISION_REGISTER.md).
- [Матрица зависимостей](docs/ProjectManagement/DEPENDENCY_MATRIX.md), [регламент изменений](docs/ProjectManagement/CHANGE_MANAGEMENT.md) и [реестр требований](docs/ProjectManagement/REQUIREMENTS_REGISTER.json).
- [CONTRIBUTING](CONTRIBUTING.md), [GitHub workflow](docs/10_GITHUB_WORKFLOW.md) и [качество](docs/09_TESTING_AND_QUALITY.md).
- [Потоки O-03](docs/ProjectManagement/O-03_WORKSTREAM_MANAGEMENT.md), [роли команды](docs/ProjectManagement/O-04_TEAM_MANAGEMENT.md), [RACI и полномочия](docs/ProjectManagement/TEAM_RACI.md), [синхронизация задач и веток](docs/ProjectManagement/TASK_AND_BRANCH_COORDINATION.md), [индекс handoff](docs/ProjectManagement/CROSS_STREAM_HANDOFF.md).
- [IP policy](docs/12_ASSET_AND_IP_POLICY.md) и [provenance](docs/ASSET_PROVENANCE.md).
- [План AgentWork](docs/AgentWork/AGENTWORK_IMPLEMENTATION_PLAN.md), [чек-лист готовности](docs/AgentWork/AGENT_READINESS_CHECKLIST.md), [реестр проблем](docs/PROJECT_PROBLEMS.md) и [индекс документации](docs/00_INDEX.md).

Оперативный статус задачи берётся из GitHub Issue и актуальных PR, принятые требования и зависимости — из Backlog/матрицы. Исторический снимок и закрытая Issue сами по себе не доказывают допуск нового задания. При расхождении остановись и сверь источники с Coordinator/владельцем; применяй change control.

## 2. Перед началом работы

1. Определи CR3D-ID, прямые зависимости, применимый gate, DoR, ведущий Stream/роль, конкретного исполнителя и reviewer. Работай только после назначенного scope и отдельного допуска владельца.
2. Сверь Git root/remote, актуальные refs, ветку, чистоту рабочей области и полные base/head SHA. Не работай в чужой или грязной области. Подтверди среду Local/Cloud/CI, фактические права, доступные инструменты, допустимость данных и бюджет/лимиты.
3. Проверь согласованный Task Contract: цель, allowed paths, claim/lock, scope, входы, проверки, evidence, fallback и rollback. Один writer на конфликтующие пути. Ветка и worktree не являются технической изоляцией прав.
4. При конфликте, stale SHA, отсутствии права/среды/evidence, изменении scope или неизвестном claim — STOP/BLOCKED. Сохрани уникальные правки; передай блокер Coordinator и владельцу. Не захватывай просроченный lock автоматически.
5. Работай только в разрешённой ветке и путях. Для docs/process цель PR — main по согласованию, для обычной функциональности — develop. Не изменяй требования, DAG, Milestones, критерии M0–M4 или чужие данные без принятого изменения.

Инструкции определяют организационный процесс; фактические полномочия определяются sandbox, доступами, политиками и owner approval. Никакая роль или текстовая инструкция не расширяет технические права.

## 3. Проверки, ревью и завершение

- Сверяй полный diff и allowed paths, выполняй применимые проверки. Для документации — Markdownlint, относительные ссылки, проверка секретов и Repository Guard. Для Unity/C#/сцен/пакетов — применимые EditMode/PlayMode на подтверждённой среде и SHA; Windows build и релиз имеют собственные критерии.
- Указывай команды, версии, exit codes, test counts и ссылки CI/evidence в Result Contract. PASS только по фактической проверке; skipped не PASS. N/A объясни, при невозможности применимой проверки — BLOCKED.
- Reviewer проверяет конкретный head SHA в read-only роли независимо от изготовления результата. Новый SHA требует повторной проверки. Если независимый reviewer недоступен, эскалируй владельцу; отдельное согласованное исключение документируется и не делает самопроверку независимой.
- Владелец отдельно утверждает конкретный результат и разрешает merge. Автор не утверждает собственный merge. Техническое исполнение merge только по отдельному разрешению для конкретного head; затем проверить merged SHA/tree, CI и sync.
- Прямой/force push в защищённые ветки, reset чужой копии, обход checks, удаление чужих данных и самовольное изменение прав запрещены. Issue закрывается только после принятия собственного результата и DoD.

## 4. Передача контекста и ограничения данных

Передавай через Issue/PR и принятый Task/Result/Handoff: CR3D-ID, base/head SHA, branch/PR, scope/allowed paths, claim/version, среду, ограничения, проверки, evidence, получателя и следующий разрешённый шаг. Получатель восстанавливает контекст по каноническим ссылкам без зависимости от истории чата.

До передачи claim новый получатель работает read-only. Прежний writer должен подтвердить остановку и сохранность результата; получатель проверяет SHA, scope, доступ и evidence. Только затем Coordinator переводит согласованный claim к новому writer, сначала в reserved. Неполный handoff возвращается/BLOCKED; при недоступности среды — согласованный fallback или BLOCKED.

Соблюдай IP policy и provenance, ограничения конкретного канала Local/Cloud/CI, Git/LFS, Issues/PR и artifacts. Не извлекай и не воспроизводи неразрешённые оригинальные материалы, не передавай секреты, личные данные, кэши Unity или запрещённые файлы. UNKNOWN и неподтверждённое право — BLOCKED, нарушение — DENY/STOP и эскалация владельцу с безопасным evidence. Не раскрывай значения секретов даже в отчёте.

Технический параллельный write, эксплуатация Hybrid, AW4a и G0.5 разрешаются только после соответствующих самостоятельных проверок и принятия владельцем. Наличие этого файла не подтверждает технический контроль или gate.

# Crusader3D — комплект проектной документации

Статус редакции: CR-2026-002 согласован владельцем и принят в `main` 2026-12-20 через [PR #123](https://github.com/Kufaga/Crusader3D/pull/123), commit `2bbd440`. G0 принят 2026-12-21. Владелец разрешил аудит M0.5 2026-12-22; выполнение отдельных карточек требует отдельного допуска.

Историческая базовая версия комплекта v0.2 утверждена владельцем проекта 2026-12-15. Roadmap v1.0 и долгосрочное направление утверждены 2026-12-20; изменения интегрируются через PR.

Crusader3D — независимый проект на Unity 6 и C#, вдохновлённый динамикой изометрических боевиков 1990-х. Это не поставка оригинальной игры и не хранилище её ресурсов.

## Состав комплекта

1. [Видение продукта](01_PRODUCT_VISION.md)
2. [Границы проекта](02_SCOPE.md)
3. [Игровой дизайн](03_GAME_DESIGN.md)
4. [Технологический стек](04_TECH_STACK.md)
5. [Архитектура](05_ARCHITECTURE.md)
6. [Контент-пайплайн](06_CONTENT_PIPELINE.md)
7. [План миграции](07_MIGRATION_PLAN.md)
8. [Дорожная карта](08_ROADMAP.md)
9. [Тестирование и качество](09_TESTING_AND_QUALITY.md)
10. [GitHub workflow](10_GITHUB_WORKFLOW.md)
11. [CI/CD](11_CI_CD.md)
12. [Политика ресурсов и IP](12_ASSET_AND_IP_POLICY.md)
13. [Риски и решения](13_RISKS_AND_DECISIONS.md)

## Материалы этапа 0

- [Референсные показатели и протокол измерений (проект CR3D-010)](REFERENCE_METRICS.md)

## Управление проектом — Backlog и Roadmap

- [Единый реестр проблем и технического долга](PROJECT_PROBLEMS.md)
- [Матрица трассировки проблем → CR3D/AGT → этап → критерий](ProjectManagement/PROBLEM_TRACEABILITY_MATRIX.md)

- [O-01 — управление Backlog (закрыта 2026-12-20; PR #117)](ProjectManagement/O-01_BACKLOG_MANAGEMENT.md)
- [Backlog — 90 зарегистрированных Issues](../BACKLOG.md)
- [Матрица зависимостей и фактических номеров Issues](ProjectManagement/DEPENDENCY_MATRIX.md)
- [Итоговый отчёт O-01](ProjectManagement/O-01_ACCEPTANCE_REPORT.md)

- [O-02 — закрыта, Roadmap и Milestones синхронизированы](ProjectManagement/O-02_ROADMAP_MANAGEMENT.md)
- [Итоговый отчёт O-02](ProjectManagement/O-02_ACCEPTANCE_REPORT.md)
- [O-05 — приёмка CR3D-080](ProjectManagement/CR3D-080_CONTROL_REPORT.md)
- [Регламент управления изменениями](ProjectManagement/CHANGE_MANAGEMENT.md)
- [Реестр решений](ProjectManagement/DECISION_REGISTER.md)
- [Трассировка требований](ProjectManagement/REQUIREMENTS_TRACEABILITY.md)
- [Машиночитаемый реестр требований](ProjectManagement/REQUIREMENTS_REGISTER.json)
- [План этапов M0–M12](ProjectManagement/MILESTONE_PLAN.md)
- [Межэтапные зависимости](ProjectManagement/MILESTONE_DEPENDENCIES.md)
- [Change Request O-02](ProjectManagement/CR-2026-001_O02_ROADMAP.md)
- [Предварительный аудит Production Readiness](ProjectManagement/PRODUCTION_READINESS_PRELIMINARY_AUDIT.md)

## AgentWork — M0.5

- [CR-2026-002 — введение окна M0.5](ProjectManagement/CR-2026-002_M05_AGENTWORK.md)
- [CR-2026-003 — гибридный режим (принят через PR #143)](ProjectManagement/CR-2026-003_HYBRID_AGENTWORK.md)
- [План агентской разработки AW0–AW5](AgentWork/AGENTWORK_IMPLEMENTATION_PLAN.md)
- [Чек-лист готовности](AgentWork/AGENT_READINESS_CHECKLIST.md)
- [Task Contract CR3D-081 и проверка DoR](ProjectManagement/CR3D-081_TASK_CONTRACT.md)
- [O-03 — управление потоками](ProjectManagement/O-03_WORKSTREAM_MANAGEMENT.md)
- [Паспорта потоков](ProjectManagement/WORKSTREAMS.md)
- [Матрица ответственности CR3D-001–090](ProjectManagement/WORKSTREAM_RESPONSIBILITY_MATRIX.md)
- [Межпоточный handoff](ProjectManagement/CROSS_STREAM_HANDOFF.md)
- [Отчёт CR3D-081](ProjectManagement/O-03_ACCEPTANCE_REPORT.md)
- [Task Contract CR3D-082 и проверка DoR](ProjectManagement/CR3D-082_TASK_CONTRACT.md)
- [O-04 — роли команды и агентов](ProjectManagement/O-04_TEAM_MANAGEMENT.md)
- [Матрица RACI и разрешений](ProjectManagement/TEAM_RACI.md)
- [Отчёт CR3D-082](ProjectManagement/CR3D-082_ACCEPTANCE_REPORT.md)
- [Task Contract CR3D-083 и проверка DoR](ProjectManagement/CR3D-083_TASK_CONTRACT.md)
- [Синхронизация задач и веток, claim/lock и handoff](ProjectManagement/TASK_AND_BRANCH_COORDINATION.md)
- [Отчёт CR3D-083](ProjectManagement/CR3D-083_ACCEPTANCE_REPORT.md)
- [Task Contract CR3D-088 и проверка DoR](ProjectManagement/CR3D-088_TASK_CONTRACT.md)
- [Отчёт CR3D-088 — классификация и provenance](ProjectManagement/CR3D-088_ACCEPTANCE_REPORT.md)
- [Task Contract CR3D-084 и проверка DoR](ProjectManagement/CR3D-084_TASK_CONTRACT.md)
- [Корневые инструкции для агентов](../AGENTS.md)
- [Результат CR3D-084](ProjectManagement/CR3D-084_ACCEPTANCE_REPORT.md)
- [Организационная приёмка M0.5 и готовность к AW3](AgentWork/AW3_ENTRY_READINESS_REPORT.md)
- [Task Contract AGT-007 — паспорта сред и проверка возможностей](AgentWork/AGT-007_TASK_CONTRACT.md)
- [ENVIRONMENT_SETUP — паспорта Local/Cloud/CI](AgentWork/ENVIRONMENT_SETUP.md)
- [Result Contract AGT-007](AgentWork/AGT-007_RESULT_CONTRACT.md)
- [Task Contract AGT-008 — Coordinator и Architect](AgentWork/AGT-008_TASK_CONTRACT.md)
- [Result Contract AGT-008](AgentWork/AGT-008_RESULT_CONTRACT.md)
- [Task Contract AGT-009 — Researcher и Developer](AgentWork/AGT-009_TASK_CONTRACT.md)
- [Result Contract AGT-009](AgentWork/AGT-009_RESULT_CONTRACT.md)
- [Task Contract AGT-010 — QA, Reviewer, DevOps и шесть Skills](AgentWork/AGT-010_TASK_CONTRACT.md)
- [Result Contract AGT-010](AgentWork/AGT-010_RESULT_CONTRACT.md)
- [Task Contract AGT-011 — изоляция двух worktree](AgentWork/AGT-011_TASK_CONTRACT.md)
- [Result Contract AGT-011](AgentWork/AGT-011_RESULT_CONTRACT.md)
- [Task Contract AGT-015 — очередь, claim и stop/rollback](AgentWork/AGT-015_TASK_CONTRACT.md)
- [Result Contract AGT-015](AgentWork/AGT-015_RESULT_CONTRACT.md)
- [Task Contract AGT-016 — независимое ревью и re-review T09](AgentWork/AGT-016_TASK_CONTRACT.md)
- [Result Contract AGT-016](AgentWork/AGT-016_RESULT_CONTRACT.md)
- [Task Contract AGT-020 — фактические полномочия, sandbox и восстановление контекста](AgentWork/AGT-020_TASK_CONTRACT.md)
- [Result Contract AGT-020](AgentWork/AGT-020_RESULT_CONTRACT.md)
- [Task Contract AGT-018](AgentWork/AGT-018_TASK_CONTRACT.md)
- [Result Contract AGT-018](AgentWork/AGT-018_RESULT_CONTRACT.md)
- [Task Contract AGT-019 — подтверждение Unity CI и фактических test counts](AgentWork/AGT-019_TASK_CONTRACT.md)
- [Result Contract AGT-019](AgentWork/AGT-019_RESULT_CONTRACT.md)
- [Аудит AW-G3 — готовность AW3 и допуск к AW4a](AgentWork/AW3_EXIT_READINESS_REPORT.md)
- [План устранения блокеров AW-G3](AgentWork/AW3_BLOCKER_REMEDIATION_PLAN.md)
- [Task Contract пакета 1](AgentWork/AW3_CLOUD_DISCOVERY_TASK_CONTRACT.md)
- [Result Contract AW-G3-P1 — Cloud discovery](AgentWork/AW3_CLOUD_DISCOVERY_RESULT.md)
- [Task Contract AW-G3-P2](AgentWork/AW3_SCOPE_ISOLATION_TASK_CONTRACT.md)
- [Result Contract AW-G3-P2 — scope isolation](AgentWork/AW3_SCOPE_ISOLATION_RESULT.md)
- [Task Contract AW-G3-P3 — limits and depth](AgentWork/AW3_LIMITS_TASK_CONTRACT.md)
- [Result Contract AW-G3-P3 — limits and depth](AgentWork/AW3_LIMITS_RESULT.md)
- [Task Contract AW-G3-P4 — protection and permissions](AgentWork/AW3_PROTECTION_TASK_CONTRACT.md)
- [Result Contract AW-G3-P4 — protection and permissions](AgentWork/AW3_PROTECTION_RESULT.md)
- [Task Contract AW-G3-P5 — fresh receiver and R15](AgentWork/AW3_RECEIVER_TASK_CONTRACT.md)
- [Result Contract AW-G3-P5 — current receiver and R15](AgentWork/AW3_RECEIVER_RESULT.md)
- [Аудит локальной среды M0.5, включая Windows-среду](AgentWork/LOCAL_ENVIRONMENT_AUDIT.md)
- [Инвентаризация локальных Git-копий (Windows)](AgentWork/LOCAL_GIT_INVENTORY.md)
- [Консолидация облачной и Windows-среды Codex, решение ENV-R01](AgentWork/CLOUD_ENVIRONMENT_CONSOLIDATION.md)

CR-2026-002 принят в main через PR #123; выполнение карточек зависит от G0, DoR и отдельных разрешений. M0.5 не новый Milestone; 90 ID сохраняются. Редакция Hybrid AgentWork принята 2026-12-24 через PR #143; CR3D-080/O-05 закрыты через PR #138. O-09 устранена по проверке четырёх чатов. CR3D-081/O-03 приняты через PR #155, Issue #70 закрыта. CR3D-082 принята через PR #159; Issue #73 закрыта. CR3D-083 принята через PR #163; Issue #74 закрыта. CR3D-088/O-08 приняты через PR #167; Issue #55 закрыта. CR3D-084/O-04 приняты через PR #171; Issue #80 закрыта. Все 6 организационных карточек M0.5 приняты. Переход к подготовке оставшихся работ AW3 согласован через PR #173; Task Contract AGT-007 принят через PR #175; после PR #176 выполнена диагностика Local/Cloud/CI, сохранённая Cloud Crusader3D подтверждена; локальные ограничения согласованы, AGT-007 закрыта после принятия PR #177. AGT-008 закрыта в согласованном объёме через [PR #181](https://github.com/Kufaga/Crusader3D/pull/181) с последовательным Local fallback; [PR #184](https://github.com/Kufaga/Crusader3D/pull/184) синхронизировал develop. [Task Contract AGT-009](AgentWork/AGT-009_TASK_CONTRACT.md) принят через PR #185, develop синхронизирован PR #186; [результат AGT-009](AgentWork/AGT-009_RESULT_CONTRACT.md) принят. AGT-009 принята и закрыта в согласованном Local объёме через [PR #187](https://github.com/Kufaga/Crusader3D/pull/187); [PR #188](https://github.com/Kufaga/Crusader3D/pull/188) синхронизировал develop. [Task Contract AGT-010](AgentWork/AGT-010_TASK_CONTRACT.md) принят через PR #189, develop синхронизирован PR #190; [результат AGT-010](AgentWork/AGT-010_RESULT_CONTRACT.md) принят. AGT-010 принята и закрыта в согласованном Local объёме через [PR #191](https://github.com/Kufaga/Crusader3D/pull/191); [PR #192](https://github.com/Kufaga/Crusader3D/pull/192) синхронизировал develop. [Task Contract AGT-011](AgentWork/AGT-011_TASK_CONTRACT.md) принят через PR #193, develop синхронизирован PR #194; [результат AGT-011](AgentWork/AGT-011_RESULT_CONTRACT.md) принят. AGT-011 принята и закрыта в согласованном Local объёме через [PR #195](https://github.com/Kufaga/Crusader3D/pull/195); [PR #196](https://github.com/Kufaga/Crusader3D/pull/196) синхронизировал develop. [Task Contract AGT-015](AgentWork/AGT-015_TASK_CONTRACT.md) принят через PR #197, develop синхронизирован PR #198; [результат AGT-015](AgentWork/AGT-015_RESULT_CONTRACT.md) принят в ограниченном объёме. AGT-015 принята и закрыта в согласованном ограниченном Local объёме через [PR #199](https://github.com/Kufaga/Crusader3D/pull/199); [PR #200](https://github.com/Kufaga/Crusader3D/pull/200) синхронизировал develop. [Task Contract AGT-016](AgentWork/AGT-016_TASK_CONTRACT.md) принят через PR #201, develop синхронизирован PR #202; [результат AGT-016](AgentWork/AGT-016_RESULT_CONTRACT.md) принят: HIGH finding на H1 и re-review H2 PASS 7/7. AGT-016 принята и закрыта через [PR #203](https://github.com/Kufaga/Crusader3D/pull/203), T09 Local PASS после независимого ревью итогового PR; [PR #204](https://github.com/Kufaga/Crusader3D/pull/204) синхронизировал develop. [Task Contract AGT-020](AgentWork/AGT-020_TASK_CONTRACT.md) принят через PR #205, develop синхронизирован PR #206. AGT-020 ACCEPTED/CLOSED через [PR #207](https://github.com/Kufaga/Crusader3D/pull/207) и sync [PR #208](https://github.com/Kufaga/Crusader3D/pull/208). T04 bounded Local PASS, T10-F01 RESOLVED, реальные GitHub approvals A06 засчитаны, T12 Local и public canonical Cloud ACCEPT на проверенном head. Exact scope ACL, Cloud T04, exact limit 2/depth 1 enforcement, direct external mutation/Issue-close и полный Hybrid остаются отдельными проверками. Cloud automatic discovery FAIL/named Architect BLOCKED; R09/R12/R13 частичные. AGT-018 ACCEPTED/CLOSED через [PR #211](https://github.com/Kufaga/Crusader3D/pull/211) и sync [PR #212](https://github.com/Kufaga/Crusader3D/pull/212). T06 PASS на обеих ветках 90/90, negative 91/91 MD001, links 90/0 и изолированный Local negative 91/1 exit 1 → 90/0 exit 0. Guard 4/4 forbidden + 1/1 allowed PASS. AGT-018-F01 согласовано: Gitleaks merge-only push 0 commits, принятый same-tree PR #209 1 commit/no leaks, PR #211 1/no leaks. T07/R10 partial. Независимые A05 и A06 PASS, claim released. AGT-019 ACCEPTED/CLOSED через [PR #215](https://github.com/Kufaga/Crusader3D/pull/215) и sync [PR #216](https://github.com/Kufaga/Crusader3D/pull/216). T08/R11 CI PASS, Unity actual 6/6 + 1/1, XML 2/2 и 6/6 evidence hashes, 6/6 controls, independent A07/A06 PASS, claim released; Local license UNKNOWN. Аудит AW-G3/AW4a принят через [PR #217](https://github.com/Kufaga/Crusader3D/pull/217) и sync [PR #218](https://github.com/Kufaga/Crusader3D/pull/218): 5/12 T PASS в принятых scope, 7/12 BLOCKED для полного AW-G3; штатный вход AW4a BLOCKED. [План устранения блокеров AW-G3](AgentWork/AW3_BLOCKER_REMEDIATION_PLAN.md) принят через [PR #219](https://github.com/Kufaga/Crusader3D/pull/219), sync [PR #220](https://github.com/Kufaga/Crusader3D/pull/220): шесть последовательных пакетов. [Task Contract пакета 1](AgentWork/AW3_CLOUD_DISCOVERY_TASK_CONTRACT.md) принят PR #221/#222. [AW-G3-P1 Result Contract](AgentWork/AW3_CLOUD_DISCOVERY_RESULT.md) принят в ограниченном объёме через [PR #224](https://github.com/Kufaga/Crusader3D/pull/224), sync [PR #226](https://github.com/Kufaga/Crusader3D/pull/226): согласованный Refresh и re-pin устранили stale checkout, current main `a81124cd25f7dd503911e8e5b645376c1a9d9012`, current Cloud CD-01 и independent Local + Cloud public canonical CD-04 10/10 PASS. Manual inventory 14/14 PASS, automatic T01/T02/named smoke BLOCKED. Native CLI/setup/UI диагностика не подтвердила supported discovery route, Start skill experiment не дал readiness benefit и восстановлен rollback. Current rollback publication `cecfgver_6b34e8dd1ba881928bc56b6e11fe1977`, exact main/tree/preservation PASS. Ограниченный результат принят после независимых A06 PASS, claim released; native T01/T02 остаются BLOCKED. [Task Contract AW-G3-P2](AgentWork/AW3_SCOPE_ISOLATION_TASK_CONTRACT.md) принят PR #227/#228. [Result Contract AW-G3-P2](AgentWork/AW3_SCOPE_ISOLATION_RESULT.md) принят в ограниченном объёме PR #229/#230 после независимых A06 PASS, claim released: Local workspace-write 1/1 positive exit 0, отдельный read-only runtime 1/1 refusal exit 1 до файлового API (filesystem ACL-specific BLOCKED), 3/3 expected fixture hashes, 12/12 evidence hashes независимо A05; exact scope ACL BLOCKED (broad TEMP grant), Cloud starting/offline два наблюдения, текущий HEAD/profile/transient route не подтверждены. Полный T04/R09 BLOCKED. [Task Contract AW-G3-P3](AgentWork/AW3_LIMITS_TASK_CONTRACT.md) принят PR #231/#232. [Result Contract AW-G3-P3](AgentWork/AW3_LIMITS_RESULT.md) принят в ограниченном объёме PR #233/#235 после независимых A06 PASS, claim released: static Local CLI/schema 501 files / 197 methods PASS, startup validation exit 0 после штатного host retry без effective limit fields; AGT-015 historical positive, override1 refusal и three-rework STOP повторно сверены, 513/513 evidence hashes независимо A05. Safe admission-only route не обнаружен, 0 third/nested/override requests, current global inventory и Cloud runtime не подтверждены. Exact limit 2/depth 1, global cap и полный T05/R09 BLOCKED. [Task Contract AW-G3-P4](AgentWork/AW3_PROTECTION_TASK_CONTRACT.md) принят PR #236/#238. [Result Contract AW-G3-P4](AgentWork/AW3_PROTECTION_RESULT.md) принят в ограниченном объёме PR #239/#240 после независимых A06 PASS, claim released: effective rulesets active, approval1/stale/last-push/thread-resolution и guard confirmed, public bypass omitted / A01 authenticated UI lists empty; current Guard 4/4 forbidden +1/1 allowed, historical PR #39 rejection retained. Gitleaks 8.24.3 first-parent counts 2/1/1/0 по #236/#238/main/develop, no leaks reported; full coverage AGT-018-F01 BLOCKED. Independent A06 exact-head bot approvals/owner merge observed; A01 scoped token metadata, A05 independently public approval and rules evidence; direct external mutation/Issue-close denial PT-05 BLOCKED (0 probes, no disposable target). 13/13 evidence hashes, 601/601 historical files, seven worktrees preserved independently A05. Full T07/T10/R10/R12 partial. [Task Contract AW-G3-P5](AgentWork/AW3_RECEIVER_TASK_CONTRACT.md) принят PR #241/#242. [Result Contract AW-G3-P5](AgentWork/AW3_RECEIVER_RESULT.md) на согласование: fresh Local A02 ACCEPT actual read-only 23/23 SHA/blob/bytes/index/working, 0 mismatches, CLI exit 0 после одного rework, Cloud report starting/offline STOP/BLOCKED, manifest не передан. 22/22 evidence hashes и 615 previous artifacts preserved; R15 candidate passport proposed (6–8h/cap 12h, 0 USD additional), отдельное owner approval требуется, full T12/R13/R15 и AW-G3/AW4a BLOCKED. Отдельный допуск каждого пакета, R15 и решение владельца; G0.5/AW4b отдельно.

## Правила актуализации

- Документация изменяется через feature-ветку и Pull Request.
- Значимые технические решения фиксируются в журнале решений.
- Milestone связывает изменения с этапом дорожной карты; Issue — с проверяемым результатом.
- Исходные ресурсы Crusader: No Remorse / No Regret не загружаются ни в Git, ни в LFS, ни в артефакты CI.

Версии изменяемых документов указываются в конце: первичная редакция v1.0, малые правки повышают минорную часть, существенные изменения разделов — мажорную часть. Исторические номера утверждённых baseline сохраняются в тексте и истории Git; неизменённые документы не переписываются ради номера.

Версия документа: v2.58

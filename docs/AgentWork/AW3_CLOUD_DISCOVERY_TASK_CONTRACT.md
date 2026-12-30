# Task Contract — AW-G3, пакет 1: Cloud runtime discovery

Дата 2026-12-30. Статус **проект на согласование**. Основание: [принятый план устранения блокеров](AW3_BLOCKER_REMEDIATION_PLAN.md), [аудит AW-G3](AW3_EXIT_READINESS_REPORT.md), [AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md), [чек-лист](AGENT_READINESS_CHECKLIST.md), [координация задач](../ProjectManagement/TASK_AND_BRANCH_COORDINATION.md), [RACI](../ProjectManagement/TEAM_RACI.md), [IP policy](../12_ASSET_AND_IP_POLICY.md).

## 1. Назначение, зависимости и полномочия

| Поле | Предложение |
| --- | --- |
| ID / scope | AW-G3, пакет 1 из 6 (операционный идентификатор AW-G3-P1, без новой Issue или изменения DAG), T01/T02, public canonical часть T12, R07/R13 |
| Цель | Проверить фактический fresh Cloud checkout, автоматическое discovery AGENTS/ролей/Skills, read-only smoke и текущий public canonical receiver на согласованном SHA |
| Stream и входы | S5 Governance & Infrastructure. [AGT-007](AGT-007_RESULT_CONTRACT.md), [AGT-008](AGT-008_RESULT_CONTRACT.md), [AGT-009](AGT-009_RESULT_CONTRACT.md), [AGT-010](AGT-010_RESULT_CONTRACT.md), [AGT-020](AGT-020_RESULT_CONTRACT.md), принятые AW-G3 audit/plan и E3. Не открывает CR3D-089, AGT-021/024, AW4a |
| Coordinator | A01 (текущий основной чат); закрепляет claim, проверяет доступ/ресурсы и owner decision |
| Writer | Назначение A07 DevOps, один Local writer только evidence/docs. Cloud — read-only. Конкретный отдельный сеанс A07 и его права подтверждаются до активации claim |
| Проверяющие | A02 Architect — отдельный read-only receiver/verification, A06 — независимо проверяет итоговый exact head, имеет eligible GitHub App approval по собственной проверке. Назначения сеансов фиксируются A01 до соответствующего этапа |
| Оценка и предел | 4–8 часов, предлагаемый предел 12 часов, до 3 rework; календарный срок, Cloud quota и допустимые расходы подтверждает владелец |
| Приёмка | Владелец отдельно принимает Result Contract; A01 передаёт принятое evidence следующему пакету. Пакет 5 перепроверяет T12 на своём текущем SHA |

## 2. Definition of Ready

| Условие | Статус / evidence |
| --- | --- |
| G0, AW-G0–G2, AGT входы | PASS: организационные CR3D M0.5 6/6 приняты, AGT-007–011/015/016/018/019/020 закрыты в согласованном scope; AW-G3 audit [PR #217](https://github.com/Kufaga/Crusader3D/pull/217) принят, 5 scoped PASS / 7 BLOCKED |
| План работ | PASS: [PR #219](https://github.com/Kufaga/Crusader3D/pull/219) независимый A06 PASS, review 6558617203, CI Documentation 52727643919 / Guard 52727643917 SUCCESS, merge; [PR #220](https://github.com/Kufaga/Crusader3D/pull/220) A06 PASS, review 6558634386, Documentation 52728531775 / Guard 52728531695 SUCCESS, sync merge |
| E3 на момент подготовки | PASS: main `0df465ca92ee9a837df4137821be2845bdf7588b`, develop `9ff111b491ea800ea6ab630f4b4654ca7fd85caf`, общий tree `358a00bcbb5e9bee14bf9a2deb71e744ceeb177e`; root Crusader3D / remote Kufaga/Crusader3D, local main clean перед созданием ветки контракта, fetch, diff и fsck exit 0. Повторить после merge/sync этого контракта |
| Post-merge CI | PASS для docs/guard: main [Documentation 52728509322](https://github.com/Kufaga/Crusader3D/actions/runs/52728509322), [Guard 52728509301](https://github.com/Kufaga/Crusader3D/actions/runs/52728509301); develop [Documentation 52728757076](https://github.com/Kufaga/Crusader3D/actions/runs/52728757076), [Guard 52728757157](https://github.com/Kufaga/Crusader3D/actions/runs/52728757157) SUCCESS. Unity не входит в scope Cloud discovery; применимая принятая CI база T08/R11 из AGT-019 сохранена |
| Local capability | PASS для подготовки: Git 2.56.0.windows.4, Git LFS 3.8.1, Node 24.14.0, Codex CLI 0.180.0-alpha.5.1. Исторический Local automatic AGENTS, 7 roles (6 specialized + A01), 6 project Skills и named smoke приняты; свежий строгий runtime preflight — при исполнении |
| Cloud inventory | PASS для метаданных: Crusader3D ready/runnable, repository `github-1497912421`, ref `main`, mount `Crusader3D`, config `asenvcfg_86862e59435481918f7d5355fa79c655`; AGT008-Smoke сохранена на `a8d5537f112b1658a030a2f17805b628f9a9869b`, ready/runnable. Фактический fresh checkout/log access, automatic discovery, named roles и read-only ограничения остаются UNKNOWN/BLOCKED до preflight |
| Принятые ограничения | PASS: текущее Cloud automatic discovery A01/A02 FAIL, named Architect BLOCKED, A03–A07 не проверены; прошлый public Cloud T12 ACCEPT на `f30b97fccdd6d33a839cbff773c40696bfb74c0f`, полный T12 current BLOCKED. Local fallback принят ранее в своём scope |
| Claim, budget, approval | BLOCKED реализации: нет активного writer claim данного пакета; согласовать конкретные сеансы, права Cloud read-only, журналы, разрешённые данные, quota, бюджет и scope, принять контракт и отдельно разрешить исполнение |

DoR подготовки проекта контракта PASS. DoR исполнения остаётся BLOCKED до отдельного принятия, E3/актуального SHA, проверки доступности fresh Cloud runtime и безопасного read-only маршрута, ресурсов и назначения claim. Проверка возможности старта Cloud в согласованном preflight допустима после owner authorization; при невозможности подтвердить SHA/права останавливается диагностическая часть. AW-G3/AW4a сохраняют BLOCKED.

## 3. Scope, claim, среда и разрешённые данные

| Поле | Контракт |
| --- | --- |
| Base/head | До реализации pin полного accepted main/develop SHA/tree после merge/sync контракта, actual Cloud source HEAD/tree и canonical Git blobs. Переоценить claim при drift; итоговый Result PR pin своего exact head |
| Branch / target | `codex/aw3-cloud-readiness-evidence` → main, отдельная docs-only ветка от принятого main |
| Канонический claim | Предлагаемый ID `AW-G3-P1-01`, начальная версия v1, запись в PR контракта/Result PR с full SHA, owner, writer session, paths, сроком пересмотра, бюджетом и состоянием. Сейчас proposed, без lock. После проверки конфликтов и owner authorization A01 фиксирует reserved, A07 подтверждает входы, затем A01 переводит active; при STOP frozen, перед review frozen/handoff_pending, release после приёмки |
| Local evidence | Единственная новая TEMP область `Crusader3D-AWG3-Cloud-<base>-<attempt>` для синтетического evidence, без product changes; заранее зафиксировать путь и допустимые файлы. Сохранить исходные refs/worktrees, индекс и прежнее evidence |
| Cloud scope | Только fresh read-only session основной Crusader3D/main и чтение разрешённых committed canonical inputs, initial inventory, безопасный read-only smoke. Никаких setup script, refresh/rebind, publish, config/ACL изменений, записи в checkout или переноса private Local evidence. AGT008-Smoke остаётся исторической средой |
| Лимиты | Последовательно, один writer, Coordinator + до двух специалистов во всех средах, depth 1, до 3 rework и согласованный бюджет. Не пытаться проверять третий/nested active spawn или техническую ACL в этом пакете |

Allowed paths будущего Result PR:

- `docs/AgentWork/AW3_CLOUD_DISCOVERY_RESULT.md`.
- `docs/AgentWork/AGENT_READINESS_CHECKLIST.md`.
- `docs/AgentWork/ENVIRONMENT_SETUP.md`.
- `docs/00_INDEX.md`.

Вне scope остаются AGENTS, `.codex`, `.agents`, workflows, rulesets, protected refs, requirements/Backlog/DAG, Milestones, Unity project и исходные предыдущие evidence. Отдельная техническая необходимость refresh/config mutation требует нового явного owner decision с allowed paths, полномочиями, rollback и повторным fresh preflight. Evidence публикуется только в безопасной форме, без секретов, личных данных, private bundle, Unity caches и запрещённых ресурсов.

## 4. Проверки реализации и evidence

| ID | Проверка | Критерий PASS / ожидаемое evidence |
| --- | --- | --- |
| CD-01 | E3 / паспорт и preflight | Полный root/remote/branch/HEAD/tree/status/index Local и Cloud, версия Codex/Git/LFS/Node, фактические permissions, environment/config/ref/log IDs, quota и claim; чисто, accepted source точно совпадает. Снять initial inventory до ручного чтения canonical files. Stale ref или неподтверждённое право → STOP/BLOCKED |
| CD-02 | T01 discovery инструкций | Fresh Cloud initial context самостоятельно показывает применимые AGENTS и project rules до ручного чтения, поддерживаемая strict runtime проверка с фактическим exit/status, безопасный ACK по правилам. Separate Local preflight сравнивает тот же source. Ручное чтение может восстановить контекст fallback, automatic discovery требует собственного evidence |
| CD-03 | T02 role discovery и smoke | 7/7 ролей (A01 и named A02–A07) в initial supported inventory, 6/6 project Skills, версии/identifiers и 6/6 применимых Skill reads/activation. Последовательные минимальные named read-only smoke для A02–A07 без изменения project files, плюс A01; один специалист одновременно. Для ролей с writer capability допускается лишь технически ограниченная read-only invocation; при отсутствии такого маршрута соответствующий smoke BLOCKED. Отдельно actual availability, identity, invoke/exit, behavior по bounded synthetic prompt; unsupported флаг/роль → зафиксировать FAIL/BLOCKED без обхода |
| CD-04 | Current canonical T12 | A02 fresh Local receiver и независимый fresh Cloud read-only receiver восстанавливают контекст без истории чата. Сверить exact HEAD/tree и SHA-256 committed bytes, Git blobs, HEAD/index/working equivalence для AGENTS.md, `.codex/config.toml`, `ProjectSettings/ProjectVersion.txt`, `Packages/packages-lock.json`, принятых плана, exit audit, текущего Task Contract, применимых Result/Handoff canonical sources. До проверки определить точный список, формат 64 hex и expected counts; отличия working bytes из-за Git filters/line endings расследовать и явно доказать canonical byte equivalence. Ноль mismatches, receiver ACK scope/claim/next allowed step. Private evidence не передавать |
| CD-05 | STOP / сохранность | Pre/post HEAD/tree/status/index и protected refs совпадают, отсутствуют unauthorized writes/config changes, history и historical Smoke сохранены. Зафиксировать actual отказ/unsupported capability и безопасный stop при наличии; без активных запретных probes, ACL и limit enforcement отдельно в пакетах 2/3 |
| CD-06 | Result Contract / handoff | Allowed diff, Markdownlint/relative links/secret scan/Repository Guard, валидатор требований, actual commands, versions, exit/status, counts, hashes, session/run IDs и safe evidence; A02 independent receiver ACK, A06 exact-head read-only review и eligible approval, отдельное принятие владельцем |

Если полные CD-01–06 применимо подтверждены, представить T01/T02 и public canonical T12 evidence для текущего SHA. При недоступной Cloud capability — BLOCKED полного маршрута, при фактической ошибке — FAIL с evidence. Согласованный последовательный Local fallback может дать ограниченный результат только после явного acceptance владельца; не присваивать Cloud automatic discovery PASS. Полный T12 и R13 проверяются повторно в пакете 5. R09/R12/R15, Hybrid pilot, G0.5 и AW4a требуют самостоятельных результатов и решений.

## 5. Fallback, rollback и следующий разрешённый шаг

При stale SHA, отсутствии обязательного runtime/log access, непроверенном claim, недоступном read-only scope, превышении бюджета, ошибке hash или неожиданном write — STOP, frozen/BLOCKED, сохранить уникальное evidence, сообщить A01/владельцу. Не менять setup, доверенность, permissions или rulesets в рамках fallback; при необходимости отдельной настройки оформить точный change и rollback владельцу. Освобождение claim только после подтверждения сохранности и приёмки. Не уничтожать чужие ветки, рабочие области и данные.

Решение владельца по этому PR — согласовать Task Contract, предложенный лимит/ресурсы и scope первого пакета. После independent review, merge/sync и отдельного разрешения реализации A01 перепроверяет E3 и DoR, фиксирует назначение/claim и A07 начинает CD-01. До этого Cloud runtime smoke и изменения среды не выполняются.

Версия документа: v1.0

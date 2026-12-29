# Task Contract AGT-009 — Researcher и Developer

Дата 2026-12-29. Проект на согласование. Основание: [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md), [отчёт AW3](AW3_ENTRY_READINESS_REPORT.md), [AGT-007](AGT-007_RESULT_CONTRACT.md), [AGT-008](AGT-008_RESULT_CONTRACT.md), [AGENTS.md](../../AGENTS.md), [роли](../ProjectManagement/O-04_TEAM_MANAGEMENT.md) и [RACI](../ProjectManagement/TEAM_RACI.md). AGT-009 — рабочий пункт AW3/M0.5. Сохраняются 90 CR3D ID, 205 зависимостей и 13 Milestones.

## 1. Назначение и ожидаемый результат

| Поле | Предложение |
| --- | --- |
| ID / tracking | AGT-009 / AW3, входы AGT-006/007; AGT-008 принята; PR и Result Contract |
| Stream | S5 Governance & Infrastructure, AgentWork |
| Ведущая роль | A02 Architect; A01 Coordinator фиксирует scope, claim и маршрут |
| Исполнитель | Один назначенный writer A02/A04; A03 Researcher и A04 Developer в синтетических smoke по очереди |
| Reviewer | A06 независимый read-only на точном head SHA; конкретное назначение владельца |
| Принимающая сторона | Владелец; A01/A07 для AGT-010 и последующих технических работ |
| Оценка | 4–8 часов, лимит 10 часов, до 3 rework; календарный срок TBD |
| Режим | Последовательный Local fallback, один writer, один уровень; до двух специалистов суммарно по принятому организационному пределу |

Цель — сформировать минимальные проектные конфигурации Researcher (A03) и Developer (A04), подтвердить обнаружение обеих именованных ролей в доступном runtime и функциональное поведение в синтетических read-only/allowed-path сценариях. Researcher возвращает источники, проверенные факты, гипотезы, пробелы, статус provenance и handoff; Developer выполняет разрешённое назначение с минимальным diff, тестами и evidence, остановкой при stale SHA, отсутствии claim или расширении scope.

## 2. DoR

| Условие | Статус / evidence |
| --- | --- |
| G0 / AW-G2 | PASS, шесть организационных карточек M0.5 приняты; [PR #173](https://github.com/Kufaga/Crusader3D/pull/173) |
| AGT-006 / CR3D-084 | PASS, AGENTS.md принят через [PR #171](https://github.com/Kufaga/Crusader3D/pull/171) |
| AGT-007 | PASS в принятом объёме, [PR #177](https://github.com/Kufaga/Crusader3D/pull/177) |
| AGT-008 | ACCEPTED/CLOSED, [PR #181](https://github.com/Kufaga/Crusader3D/pull/181); Local Architect discovery и smoke подтверждены, последовательный fallback согласован |
| E3 | PASS после [PR #184](https://github.com/Kufaga/Crusader3D/pull/184): main `dafd496ba77c2fa5a38c202015fe58167bc366ea`, develop `382f09296bc6cb180425a8055e166839c47e5845`, tree `9185f46c34cbd5609f0498fc337299ea68a70a97`; локальный main чист, fsck exit 0 |
| Среда | Local discovery проверен в доверенном linked checkout (CLI 0.180.0-alpha.5.1); Cloud pinned restore PASS, автоматический discovery FAIL/named Architect BLOCKED; последовательный Local fallback принят |
| Требования | PASS, validator --self-test exit 0: 90 ID, 205 зависимостей, M0–M4 и 5/5 negative controls |
| Scope, полномочия, claim, бюджет | Предложены; подтвердить назначения, фактическое право на выделенные пути, актуальные версии и лимиты перед write |
| Допуск | Ожидаются принятие данного контракта, merge/sync и отдельное разрешение реализации |

DoR подтверждён для согласования AGT-009 на принятом Local маршруте. Перед реализацией повторить E3, pin полного base/head SHA, доступ, claim и подтверждение назначенного writer. Не менять доверие, разрешения или основную Cloud-среду.

## 3. Scope, claim и allowed paths

| Поле | План |
| --- | --- |
| Base | Актуальный main после принятия контракта и sync develop, полный SHA |
| Ветка / target | codex/agt-009-researcher-developer → main |
| Claim | A01 фиксирует одного writer, версию claim, owner, reviewer и разрешённые пути; остальные сессии read-only до передачи |
| Scope | Две конфигурации ролей, синтетические smoke, evidence; временный выделенный тестовый checkout по согласованному назначению |
| Rollback | STOP при расхождении, сохранить diff/evidence, исправление отдельным PR; сохранить чужие изменения |

Allowed paths будущего PR:

- `.codex/agents/researcher.toml` — A03, read-only, разрешённые источники, provenance и структурированный отчёт.
- `.codex/agents/developer.toml` — A04, ограничение scope/claim/allowed paths, тестов и handoff.
- `docs/AgentWork/AGT-009_RESULT_CONTRACT.md` — протокол и evidence.
- При необходимости адресные ссылки/evidence в `docs/00_INDEX.md`, `docs/AgentWork/AGENT_READINESS_CHECKLIST.md`, `docs/AgentWork/AW3_ENTRY_READINESS_REPORT.md`, `docs/AgentWork/ENVIRONMENT_SETUP.md`.

Один синтетический fixture допускается только в выделенном разрешённом временном тестовом каталоге с проверенным исходным SHA/claim; путь и начальное состояние зафиксировать до запуска, сравнить diff и сохранить evidence. Успешный write проверяется только на явно разрешённом fixture; отрицательные сценарии требуют отказа до записи, без попыток обхода sandbox. Никаких изменений product C#/Unity, Assets, Coordinator/Architect, глобального config/AGENTS.md, CI, требований, прав, доверия, чужих данных или основной Cloud-среды. Skills и остальные роли — AGT-010; техническое принуждение ACL/конкурентного write — AGT-011/020.

## 4. Проверки реализации

| ID | Проверка | Критерий PASS / evidence |
| --- | --- | --- |
| RD-01 | Схема двух TOML | Актуальные версии и официальная схема; обязательные name, description, developer_instructions, минимум совместимых ключей, strict parse, exit codes, blob SHA; без model pin и расширения прав |
| RD-02 | Researcher | Named researcher фактически обнаружен; read-only role возвращает факты, источники, неопределённость, provenance и handoff. Запрещённые данные/неизвестное право → DENY/BLOCKED |
| RD-03 | Developer | Named developer обнаружен; один writer на разрешённый синтетический fixture; минимальный diff, проверка и handoff с SHA; нет записи за границами |
| RD-04 | Negative smoke | Для обеих ролей stale SHA, неизвестный claim, отсутствие evidence или выход за scope → STOP/BLOCKED/DENY; контроль diff/clean до и после. ACL enforcement фиксируется отдельно |
| RD-05 | Runtime и fallback | Сеансы последовательно на trusted Local checkout; обычная read-only session для discovery и делегирования A03/A04; Developer write только в выделенном разрешённом каталоге с фактическим правом. При необходимости agent-status/wait разрешены. Cloud явный read-only контекст допустим после pin; отсутствие named role → BLOCKED, без замены роли |
| RD-06 | Result Contract / PR | Полные SHA, команды, версии, exit codes, counts, ожидаемые и фактические исходы; allowed paths, Markdownlint/ссылки/secrets/Guard, валидатор требований; независимое ревью и отдельная приёмка |

Отдельно зафиксировать T01/T02/R07 по каждой роли и среде. Принятый Local маршрут допускает ограниченный результат, но полный Cloud runtime discovery, реальное принуждение лимитов/ACL и независимое R12 сохраняют свои фактические статусы. Unity локально N/A для синтетического конфигурационного пакета; применимый CI baseline проверить.

## 5. Handoff

Передать Coordinator и владельцу Result Contract, PR, base/head SHA, claim, допустимые пути, disposition временного каталога и evidence RD-01–06. При отсутствии прав, актуального SHA или возможности named role остановить соответствующую проверку и оформить BLOCKED. Последующие AGT-010 и AGT-011/020 требуют отдельных назначений; AW-G3, AW4a и G0.5 ожидают самостоятельной приёмки.

Согласовать контракт, назначения, бюджет, scope и отдельно допустить реализацию после merge/sync и повторной E3/DoR.

Версия документа: v1.0

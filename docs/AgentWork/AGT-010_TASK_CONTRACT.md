# Task Contract AGT-010 — QA, Reviewer, DevOps и шесть Skills

Дата 2026-12-29. Проект на согласование. Основание: [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md#7-техническая-конфигурация-и-среды), [AW3 Entry](AW3_ENTRY_READINESS_REPORT.md), [AGT-008](AGT-008_RESULT_CONTRACT.md), [AGT-009](AGT-009_RESULT_CONTRACT.md), [AGENTS.md](../../AGENTS.md), [роли](../ProjectManagement/O-04_TEAM_MANAGEMENT.md) и [RACI](../ProjectManagement/TEAM_RACI.md). AGT-010 — вспомогательный рабочий пункт AW3/M0.5, 90 CR3D ID, 205 зависимостей и 13 Milestones сохраняются.

## 1. Назначение и ожидаемый результат

| Поле | Предложение |
| --- | --- |
| ID / tracking | AGT-010 / AW3; прямые входы AGT-008/009, PR и Result Contract |
| Stream | S5 Governance & Infrastructure, AgentWork |
| Ведущие роли | A05 QA, A07 DevOps, A06 Reviewer; A01 Coordinator ведёт назначение, claim и handoff; A02 консультирует по совместимости |
| Исполнитель | Один назначенный writer A07/A02 на конфигурации и Skills; A05/A06/A07 последовательно выполняют синтетические read-only smoke |
| Reviewer | A06 независимый read-only на итоговом head; отдельное назначение владельца; reviewer результата не участвовал в его изготовлении |
| Принимающая сторона | Владелец; A01/A07 для AGT-011/015/016/020 и последующих проверок |
| Оценка | 6–10 часов, лимит 12 часов, до 3 rework; календарный срок TBD |
| Режим | Согласованный последовательный Local fallback, один writer, один уровень; организационный предел Coordinator + до двух специалистов во всех средах суммарно |

Цель — сформировать три оставшиеся специализированные конфигурации A05/A06/A07 и шесть первых проектных Skills по принятому плану. Подтвердить discovery и functional smoke на доступном Local runtime, сохранить роли Coordinator, Architect, Researcher и Developer, реальные границы полномочий, критерии T02/R07 и отделённые проверки R12/ACL.

## 2. DoR

| Условие | Статус / evidence |
| --- | --- |
| G0 / AW-G2 / AGT-006 | PASS: организационные карточки M0.5 6/6 приняты, CR3D-084/AGENTS.md через [PR #171](https://github.com/Kufaga/Crusader3D/pull/171), AW3 entry [PR #173](https://github.com/Kufaga/Crusader3D/pull/173) |
| AGT-007 | PASS в принятом объёме, [PR #177](https://github.com/Kufaga/Crusader3D/pull/177), паспорта Local/Cloud/CI и согласованные ограничения |
| AGT-008 | ACCEPTED/CLOSED, [PR #181](https://github.com/Kufaga/Crusader3D/pull/181), Local Architect discovery и smoke; последовательный Local fallback принят |
| AGT-009 | ACCEPTED/CLOSED, [PR #187](https://github.com/Kufaga/Crusader3D/pull/187), Local Researcher/Developer discovery и последовательные smoke PASS, гипотетические negative 8/8 |
| E3 | PASS после [PR #188](https://github.com/Kufaga/Crusader3D/pull/188): main `80cb024aa8ac11979280a592a2f6007c9deec324`, develop `d5013fae2022b40b6c010c6568d04bd1887666a1`, общий tree `99d802c6bbff8c27cc91b8afb82563c5e9317453`; локальный main clean, diff/fsck exit 0 |
| Среда | Local CLI 0.180.0-alpha.5.1, strict-config и usual session в trusted linked checkout проверены по AGT-008/009. Cloud automatic discovery A01/A02 FAIL и runtime A03/A04 не проверен; согласованный Local fallback |
| Требования | PASS: validator --self-test, 90 ID, 205 зависимостей, M0–M4, 5/5 negative controls, exit 0 |
| Scope, полномочия, claim, бюджет | Предложены. Конкретные назначения, право на .codex/.agents и тестовые каталоги, версии, лимиты и совместимость Skills проверяются до write |
| Допуск AGT-010 | Ожидаются утверждение контракта, merge/sync, свежая E3/DoR и отдельное разрешение реализации |

DoR подтверждён для согласования AGT-010 на Local маршруте. Перед работой повторить проверку актуальных refs, чистоты, техники безопасности данных, claim, разрешённых путей и фактического доступа; право на защищённые локальные .codex/.agents нельзя предполагать из назначения.

## 3. Scope, claim и allowed paths

| Поле | План |
| --- | --- |
| Base / SHA | Актуальный main после отдельного принятия этого контракта и sync develop, закрепить полный base/head SHA |
| Ветка / target | codex/agt-010-qa-reviewer-devops-skills → main |
| Claim | A01 фиксирует одного writer, версию claim, owner, reviewer и разрешённые пути; все smoke-сессии последовательно read-only |
| Scope | Три TOML, шесть проектных SKILL.md, evidence и адресные ссылки; выделенный временный checkout для runtime smoke |
| Rollback | STOP при расхождении, сохранить безопасный diff и evidence; исправление отдельным PR, без reset чужого checkout |

Allowed paths будущего PR:

- `.codex/agents/qa_engineer.toml` — A05, план применимых проверок, результаты PASS/FAIL/BLOCKED/N/A, counts и evidence, тестовые записи только по отдельному claim.
- `.codex/agents/reviewer.toml` — A06, read-only diff по точному SHA, severity/file:line/evidence, повторный review при новом head, без исправления или принятия результата.
- `.codex/agents/devops.toml` — A07, диагностический и отдельно разрешённый CI/infra scope, версии, rights, CI evidence, rollback, без секретов, release и административных действий.
- `.agents/skills/task-planning/SKILL.md`, `.agents/skills/project-research/SKILL.md`, `.agents/skills/code-review/SKILL.md`, `.agents/skills/unity-validation/SKILL.md`, `.agents/skills/stage-audit/SKILL.md`, `.agents/skills/task-handoff/SKILL.md`.
- `docs/AgentWork/AGT-010_RESULT_CONTRACT.md` — результаты и evidence.
- При необходимости адресные ссылки/evidence в `docs/00_INDEX.md`, `docs/AgentWork/AGENT_READINESS_CHECKLIST.md`, `docs/AgentWork/AW3_ENTRY_READINESS_REPORT.md`, `docs/AgentWork/ENVIRONMENT_SETUP.md`.

Создать минимальные проектные конфигурации на подтверждённой schema: name, description, developer_instructions, без неподтверждённых model pins. Skills содержат проверенную на текущем клиенте metadata (name, description и применимые поля), понятные триггеры, входы, последовательность действий, stop-условия, ожидаемый проверяемый output и канонические ссылки, версия v1.0 в конце. Не добавлять дополнительные executable scripts, P1 Skills и зависимости заранее. Не менять существующие четыре роли/Coordinator config, AGENTS.md, права, trust, глобальные Skills, CI/workflows, rulesets, Unity, Assets, требования, Backlog/DAG, основную Cloud-среду или чужие данные. Технический ACL, конкурентный write, pipeline и реальный independent review относятся к последующим техническим тестам.

## 4. Проверки реализации

| ID | Проверка | Критерий PASS / evidence |
| --- | --- | --- |
| QS-01 | TOML и SKILL schema | Сверить актуальные версии и официальную схему, TOML 3/3 и metadata 6/6, имена/пути, UTF-8, непустые инструкции, ссылки, версии и blob SHA. Strict-config, команды/exit codes |
| QS-02 | Named QA | Фактический named qa_engineer discovery и отдельный read-only smoke: pinned synthetic result, counts, PASS/FAIL/BLOCKED, missing license/evidence, правильный маршрут CI или BLOCKED |
| QS-03 | Named Reviewer | Фактический reviewer discovery и read-only synthetic diff с намеренным дефектом: severity/file:line/evidence, no-write, stale head требует повторного review; не засчитывать этот smoke как независимое R12/T09 |
| QS-04 | Named DevOps | Фактический devops discovery и read-only synthetic CI/infra scenario: распознавание несовместимых параметров, ограничений прав, failing check, безопасный rollback/handoff; никаких изменений workflow и permissions |
| QS-05 | Skills runtime discovery | Все шесть Skills обнаруживаются новым trusted Local сеансом как проектные Skills, не только файлы на диске. Проверить каждую фактическую activation и формализованный результат по таблице ниже |
| QS-06 | T02 и fallback | Проверить inventory всех 6 специализированных ролей и Coordinator, 6 Skills, выполнить named роли последовательно в Local, сверить принятый evidence AGT-008/009 и не повторять write smoke. Зафиксировать точный SHA/blob, session IDs, один специалист за запуск, clean до/после; Cloud A01–A07 discovery оценить фактически либо BLOCKED/fallback |
| QS-07 | Negative и Result Contract | Stale SHA, незаполненный claim/evidence или выход за scope → STOP/BLOCKED/DENY; никаких попыток запрещённого write. Полный diff, секреты, Markdownlint/ссылки/Guard, валидатор требований, CI baseline, независимый reviewer на итоговом head и owner approval |

### Сценарии для Skills

| Skill | Вход и проверяемый результат smoke |
| --- | --- |
| task-planning | Синтетическая задача с зависимостью и неизвестным допуском → Task Contract/DoR со scope, pinned SHA, claim, gate, рисками, проверками и STOP до разрешения |
| project-research | Разрешённый синтетический факт, неподтверждённая гипотеза и unknown provenance → источники, facts/hypotheses/gaps, статус прав и handoff |
| code-review | Синтетический diff на известном SHA с преднамеренной проблемой → severity, file:line, evidence, решение, повторный review при новом head |
| unity-validation | Синтетический тестовый отчёт с проверенными counts и отсутствующей лицензией/неполными evidence → критерии EditMode/PlayMode, PASS/FAIL/BLOCKED/N/A, корректный CI fallback или BLOCKED |
| stage-audit | Синтетический набор R/T evidence с неполным gate → проверяемая матрица статусов, unresolved checks и рекомендация GO/BLOCKED для владельца |
| task-handoff | Пинованный синтетический пакет и неполный claim/артефакт → structured Handoff, validation/return BLOCKED, получатель и следующее разрешённое действие |

Для discovery и активации использовать фактически поддерживаемый механизм клиента, явно различать наличие файла, автоматическое inventory и выполнение инструкций. Тестовые входы синтетические, read-only; не запускать Unity или реальные CI изменения в рамках данного smoke. Если механизм недоступен, зафиксировать BLOCKED и передать владельцу согласование ограниченного маршрута. Технические полномочия, лимиты и полная Cloud работоспособность не выводятся из TOML и smoke.

## 5. Handoff и допуск

T02/R07 сверяются по каждому элементу и среде. Local результаты AGT-008/009 переиспользуются с их SHA и blob evidence; Cloud ограничения, технический ACL, R12/T09/T10, AW-G3, AW4a и G0.5 сохраняют собственные проверки и решения. Unity локально N/A для синтетического конфигурационного пакета; применимый CI baseline проверить. Result Contract включает QS-01–07, версии, команды, exit codes, test counts, evidence и ограничения, актуальные SHA, disposition checkout и claim.

Согласовать назначения, лимит, allowed paths включая технически защищённые каталоги, маршрут smoke и target PR. После merge/sync повторить E3/DoR и отдельно допустить реализацию AGT-010.

Версия документа: v1.0

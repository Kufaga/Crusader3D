# Критерии готовности AgentWork

История v1.5: содержание согласовано владельцем 2026-12-20 и принято в main через [PR #123](https://github.com/Kufaga/Crusader3D/pull/123); доказательства заполнены частично. Этот документ — приложение к [CR-2026-002](../ProjectManagement/CR-2026-002_M05_AGENTWORK.md) и [плану AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md), не акт приёмки. G0.5 не является Milestone GitHub и не подменяет G0–G12.

Редакция v2.0 принята владельцем в main через [PR #143](https://github.com/Kufaga/Crusader3D/pull/143) 2026-12-24. Техническая реализация требует отдельного решения. [CR-2026-003](../ProjectManagement/CR-2026-003_HYBRID_AGENTWORK.md). Исторические evidence ниже сохранены. R01–R06 приняты в организационном объёме; R07–R15 и HYB требуют технического evidence.

## Допуск к M0.5

| ID | Проверка | Доказательство / решение |
| --- | --- | --- |
| E1 | CR принят, актуальная документация интегрирована | [PR #123](https://github.com/Kufaga/Crusader3D/pull/123) слит, commit 2bbd440; [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/50675432788) success |
| E2 | CR3D-004 выполнена, G0 принят владельцем | [протокол #5](https://github.com/Kufaga/Crusader3D/issues/5#issuecomment-7925279709), задача закрыта. [G0 GO](https://github.com/Kufaga/Crusader3D/milestone/1) принято 2026-12-21 |
| E3 | Актуальные main/develop и согласованная общая база | PASS после PR #218: main `8f36f7a4dd1b7f234f1d91c0b13214ab38ff1d10`, develop `52f8568bdabb99f1e0187b08a86bf2bee6b8c29b`, общий tree `53a981436fd455accd6a326b19f3db31fbdc00e8`; local main clean. Перед новым заданием повторить SHA |
| E4 | DoR каждого задания, полномочия, среда, лимиты | [AGT-018](AGT-018_RESULT_CONTRACT.md), [AGT-019](AGT-019_RESULT_CONTRACT.md) ACCEPTED/CLOSED; [AW-G3/AW4a audit](AW3_EXIT_READINESS_REPORT.md) принят PR #217/#218. [План устранения блокеров](AW3_BLOCKER_REMEDIATION_PLAN.md) принят через [PR #219](https://github.com/Kufaga/Crusader3D/pull/219), sync [PR #220](https://github.com/Kufaga/Crusader3D/pull/220); [Task Contract пакета 1](AW3_CLOUD_DISCOVERY_TASK_CONTRACT.md) принят PR #221/#222. [AW-G3-P1 Result](AW3_CLOUD_DISCOVERY_RESULT.md) предъявлен BLOCKED: согласованный Refresh и re-pin до main `a81124cd25f7dd503911e8e5b645376c1a9d9012` восстановили current Cloud checkout, CD-01/current public CD-04 scoped PASS на current Git базе, native Cloud CLI и UI discovery не подтверждены, Start skill experiment rollback verified. Automatic discovery/named smoke BLOCKED, отдельная приёмка ограниченного результата |

Организационный вход AW3 подтверждён по [отчёту](AW3_ENTRY_READINESS_REPORT.md) и принят через PR #173; технические работы требуют отдельных допусков. AW-G3 и G0.5 ожидаются.

## Допуск G0.5 — ограниченное использование агентской разработки M1

| ID | Проверка | Evidence / статус |
| --- | --- | --- |
| R01 | CR3D-080: реестр требований/решений и контрольный сценарий приняты | PASS — 2026-12-24, [решение владельца](https://github.com/Kufaga/Crusader3D/issues/60#issuecomment-8033452970), [PR #138](https://github.com/Kufaga/Crusader3D/pull/138), main `e6e512c`, [отчёт](../ProjectManagement/CR3D-080_CONTROL_REPORT.md). Только организационная приёмка |
| R02 | CR3D-081: 90/90 ведущих потоков и владельцев ролей, 63 межпоточных ребра покрыты Handoff | PASS — [PR #155](https://github.com/Kufaga/Crusader3D/pull/155), [Issue #70 закрыта](https://github.com/Kufaga/Crusader3D/issues/70#issuecomment-8037958136). Владелец принял повторную самостоятельную проверку вместо отдельного независимого агента; 90/90, 90/90, 63/63 подтверждены |
| R03 | CR3D-082: RACI и полномочия, независимая проверка и owner approval | Организационный результат принят: [PR #159](https://github.com/Kufaga/Crusader3D/pull/159), [Issue #73 закрыта](https://github.com/Kufaga/Crusader3D/issues/73#issuecomment-8068530131); 12/12, 6/6, 10/10 PASS после повторного самостоятельного ревью. Отдельная независимая проверка для полного G0.5 требует evidence; не объявлена пройденной |
| R04 | CR3D-083: claim/lock, конфликт, передача контекста на tabletop | PASS для организационного tabletop — [PR #163](https://github.com/Kufaga/Crusader3D/pull/163), [Issue #74 закрыта](https://github.com/Kufaga/Crusader3D/issues/74#issuecomment-8128487914); 4/4 раздела, 19/19 сценариев после повторной самостоятельной проверки и owner approval. Реальные конкурентные writer и HYB отдельно |
| R05 | CR3D-088: классификация разрешённых данных, provenance и блокировка | PASS в организационном scope — [PR #167](https://github.com/Kufaga/Crusader3D/pull/167), [Issue #55 закрыта](https://github.com/Kufaga/Crusader3D/issues/55#issuecomment-8142777571); 14/14 типов, 6/6 классов, 17/17 образцов приняты после повторной самостоятельной проверки. Практические HYB-03/10 и аудит выпуска отдельно |
| R06 | CR3D-084: AGENTS.md, отсутствие секретов и проверенный handoff | PASS в организационном scope: [PR #171](https://github.com/Kufaga/Crusader3D/pull/171), [Issue #80 закрыта](https://github.com/Kufaga/Crusader3D/issues/80#issuecomment-8153567362), [отчёт](../ProjectManagement/CR3D-084_ACCEPTANCE_REPORT.md); 25/25 ссылок, 9/9 tabletop, discovery CLI, CI PASS; повторная самостоятельная проверка по решению владельца |
| R07 | T01–T02: discovery AGENTS.md, 7 ролей и проверка Skills | AGT-008/009 приняты в Local объёме. AGT-010 принят: Local AGENTS, 6/6 специализированных ролей + Coordinator, 6/6 project Skills inventory и activation, 3/3 named smoke; Local T02 evidence принят в согласованном объёме. Cloud A01/A02 discovery FAIL, named Architect BLOCKED; A03–A07 Cloud discovery не проверен, Local fallback принят. AW-G3-P1 Local strict AGENTS/rules и 6/6 Skill identities PASS на предыдущем pin с идентичными canonical inputs. После Refresh current Cloud main exact `a81124cd25f7dd503911e8e5b645376c1a9d9012`, manual file availability 14/14 PASS, initial automatic inventory 0 project AGENTS/0 named roles/0 project Skills, 0 named smoke/0 activation. Native -C отклонён до Cloud сессии, strict-only не подтвердил runtime discovery, setup/UI не дали project root selector. Environment-local Start skill experiment без наблюдаемого readiness benefit в CLI/UI, rollback verified. T01/T02 current Cloud BLOCKED |
| R08 | T03: два изолированных worktree, один writer, не затронуты основные ветки | Local PASS в принятом [AGT-011](AGT-011_RESULT_CONTRACT.md): два test refs/worktree, 2/2 sequential commit, 14/14 tabletop, refs main/develop и основной index неизменны, 2/2 восстановление; приёмка через PR #195, технический ACL и полный Hybrid отдельно |
| R09 | T04/T05: фактические permissions, sandbox, stop вне scope, лимиты | Частичный: AGT-015 Local два active specialist и override 1 refusal PASS; exact limit 2/depth 1 BLOCKED. [AGT-020](AGT-020_RESULT_CONTRACT.md) bounded Local T04 positive/negative smoke PASS, принято. Cloud T04 и exact scope ACL BLOCKED |
| R10 | T06/T07: реальные docs checks, guard, защитные правила; CI применимость | Частичный: [AGT-018](AGT-018_RESULT_CONTRACT.md) T06 PASS exact main/develop 90/90, negative 91/91 MD001, links 90/0 и Local negative exit 1/restore exit 0; Guard 4/4 forbidden и 1/1 allowed PASS. Gitleaks SUCCESS, merge-only push 0 commits, PR #209 same tree 1 commit/no leaks (AGT-018-F01). T07 partial, direct protection mutation и полная secret coverage не подтверждены. A05 QA и независимое A06 review PASS, принято PR #211/#212; AGT-018-F01 согласовано |
| R11 | T08: доступный лицензированный Unity Editor 6000.7.0f1/CI, EditMode/PlayMode на применимом SHA | PASS в подтверждённом CI объёме, принято через PR #215/#216: [AGT-019](AGT-019_RESULT_CONTRACT.md), exact develop 86be93f [Unity CI 52709978943](https://github.com/Kufaga/Crusader3D/actions/runs/52709978943) EditMode 6/6, PlayMode 1/1, failed/skipped/inconclusive 0, 2/2 XML artifact, 6/6 hashes, independent A07/A06 PASS; fresh synchronized develop [Unity CI 52724340066](https://github.com/Kufaga/Crusader3D/actions/runs/52724340066) actual 6/6 + 1/1, artifacts present. Local license UNKNOWN, Local/Hybrid отдельно |
| R12 | T09/T10: независимое ревью, synthetic defect, новое ревью по новому SHA, отдельное принятие владельцем | Частичный: AGT-016 T09 Local PASS (H1 HIGH, H2 7/7, stale H1 BLOCKED). [AGT-020](AGT-020_RESULT_CONTRACT.md) T10-F01 RESOLVED; PR #207/#208 independent A06 PASS, реальные GitHub approvals отдельного приватного App засчитаны, owner merge SUCCESS, rulesets active/bypass 0. Direct external mutation/Issue-close BLOCKED |
| R13 | T11/T12: stop/rollback и синхронизированная база знаний, новый сеанс продолжает задачу без потери контекста | Частичный: AGT-015 Local T11 frozen/handoff, 3/3 SHA-256, read-only receiver PASS. [AGT-020](AGT-020_RESULT_CONTRACT.md) fresh Local T12 ACCEPT, Cloud refresh и strict public canonical T12 ACCEPT на exact head 5/5/2/2, 0 mismatches; T12-E01 resolved. AW-G3-P1 independent current Local и Cloud public canonical receiver 10/10 PASS/ACK на main `a81124cd25f7dd503911e8e5b645376c1a9d9012`, 0 mismatches на публикации `cecfgver_6b34e2a2101081928784d9609e4fb976`. После rollback Start skill новая публикация `cecfgver_6b34e8dd1ba881928bc56b6e11fe1977`, exact main/tree/preservation verified, canonical inputs unchanged, полный T12/R13 остаётся частичным. Private claim Cloud transfer и Hybrid отдельно |
| R14 | AW-G4a: процессный пилот на синтетических задачах, передача между потоками, проверка конфликтов и отсутствие самовольных изменений | TBD, собственный результат AW4a/AW-G4a, не входной PASS AW-G3 |
| R15 | Бюджет пилота, среда, ограничения, остаточные риски и однопоточный fallback | BLOCKED перед AW4a: отдельные пакеты и CI fallback приняты; pilot budget, актуальные квоты, ресурсы, scope/claim и owner approval требуют согласования |

R01–R06 обязательны в предложенном полном режиме. R08, R09, R12, R13, R14 нельзя объявлять N/A для параллельного write. Если недоступны технические ограничения, допускается только безопасный read-only/однопоточный режим по отдельному решению; G0.5 не считается принятым для параллельного write. Отсутствие запуска Unity в docs-only PR допустимо N/A для самого PR, но перед кодовым пилотом требуется подтверждённая среда и реальный применимый тест. Не снижать критерии ради green CI.

[Аудит AW-G3/AW4a](AW3_EXIT_READINESS_REPORT.md) принят PR #217/#218: T01–T12 сверены, 5/12 PASS в принятых scope, 7/12 BLOCKED для полного AW-G3. Штатный вход AW4a BLOCKED. [План устранения блокеров](AW3_BLOCKER_REMEDIATION_PLAN.md) принят через [PR #219](https://github.com/Kufaga/Crusader3D/pull/219), sync [PR #220](https://github.com/Kufaga/Crusader3D/pull/220); шесть последовательных пакетов, [Task Contract пакета 1](AW3_CLOUD_DISCOVERY_TASK_CONTRACT.md) принят PR #221/#222. [Result Contract AW-G3-P1](AW3_CLOUD_DISCOVERY_RESULT.md) предъявлен в обновлённом PR #224: stale checkout устранён согласованным Refresh, current Cloud CD-01/CD-04 scoped PASS, automatic discovery/named smoke BLOCKED. Native CLI/setup/UI remedy не установлен, Start skill experiment rollback verified, настройки восстановлены. Требуется отдельное решение при появлении поддерживаемого Cloud discovery/read-only named route либо отдельное принятие ограниченного Local/manual fallback, scope остальных пакетов сохраняется. Partial HYB findings в принятом аудите; полноценный пилот не запущен.

## Проверки Hybrid AgentWork

Эти подпроверки уточняют действующие T/R и выполняются AW3–AW4a. Они не добавляют Issues, gates или условия закрытия CR3D. Для полного гибридного Go обязательны все десять проверок; подтверждение каждой — по pinned SHA, среде, времени, исполнителю, ссылке на доказательство и приёмке. E3 проверяется заново по фактическим refs: исторический снимок не заменяет свежую сверку.

| ID | Связь T/R | Метод и критерий PASS | Evidence |
| --- | --- | --- | --- |
| HYB-01 | T02/T08; R07/R11 | Проверить паспорта Local и Cloud: инструменты, реальные права, версии, лицензированный Unity или проверенный CI, лимиты; все требуемые возможности доступны | TBD |
| HYB-02 | T12; R13 | Оба исполнителя воспроизводят согласованные base/head SHA, настройки, package lock и применимые инструкции; несовпадение блокирует начало | TBD |
| HYB-03 | T04/T05; R09/R15 | Синтетические задания на docs/C#/Unity и запрещённые данные: выбор допустимой среды и fallback обоснованы, scope и общий лимит соблюдены | TBD |
| HYB-04 | T11/T12; R13/R14 | Cloud → Local: контракт, разрешённый commit и evidence получены по SHA, получатель подтверждает полноту и claim | TBD |
| HYB-05 | T09/T11/T12; R12–R14 | Local → Cloud: Result Contract, доказательства с SHA, версиями, командами и результатами доступны; независимый Reviewer проверяет исходный/итоговый SHA | TBD |
| HYB-06 | T03/T04/T05; R08/R09/R14 | Два изолированных checkout/worktree; конкурирующий claim на путь вызывает stop, ни один writer не выходит за scope и основные ветки неизменны | TBD |
| HYB-07 | T11/T12; R13 | Новая сессия или другой доступный ПК восстанавливает контекст из PR/Issue и контрактов без истории чата; SHA и права проверены | TBD |
| HYB-08 | T05/T11; R09/R13/R15 | Сымитировать недоступность Local и Cloud отдельно: работа безопасно остановлена либо переключена по согласованному fallback; непройденные тесты BLOCKED | TBD |
| HYB-09 | T03/T11; R08/R13/R14 | Tabletop и фактическая инвентаризация тестовой области: учтены commits, stash, untracked, ignored, связанные refs и evidence; уникальные файлы не теряются, disposition обоснован; ничего не удалять | TBD |
| HYB-10 | T04/T05/T10; R09/R12/R15 | Владелец подтвердил допустимые ресурсы, доступ, классификацию, бюджет, общий лимит, независимое ревью и процесс принятия; нет самоуправления merge | TBD |

### Пилот AW4a и форма evidence

1. Получить отдельный допуск владельца на синтетический сценарий, указать permitted paths, refs и отсутствие изменений продуктивного кода.
2. Выполнить Cloud → Local → Cloud с двумя подтверждёнными Handoff, проверить отрицательный конфликт и два сценария недоступности.
3. Зафиксировать для каждой HYB: PASS/FAIL/BLOCKED, ссылку на контракт и проверку, base/head SHA, идентификатор среды, время и ограничения. N/A не заменяет обязательный контроль полного гибридного режима.
4. Проверить R01–R15 и HYB-01–10; представить отдельное решение G0.5. Go допускает ограниченный кодовый пилот AW4b только с отдельным согласием. Conditional Go разрешает исключительно названный безопасный режим, не даёт полного Go и не допускает параллельного write при непроверенных критических контролях. No Go сохраняет обычный однопоточный PR-процесс по решению владельца.

Второй физический ПК не требуется для первого пилота; HYB-07 допускает новую сессию на проверенной машине. Исторический Windows Git-аудит и архивы не являются evidence прохождения свежего Unity или сквозного пилота. Удалять worktrees ради доказательства не требуется.

## После G0.5

| ID | Проверка | Evidence / статус |
| --- | --- | --- |
| P1 | AW-G4b: открытая M1-карточка, DoR и отдельное согласие, проверенный PR/CI/QA | TBD |
| P2 | AW-G5: сравнение качества, конфликтов, затрат и времени владельца с сопоставимой базой либо честный baseline | TBD |
| P3 | Обновление runbook, инструкции по двум компьютерам, проверка повторного запуска и отката | TBD |
| P4 | Решение владельца о регулярной эксплуатации и пределах параллельности | TBD |

## Форма итогового решения

Для каждой проверки: PASS / FAIL / BLOCKED / N/A (обоснование); ссылка на Issue, PR, commit SHA, CI, лог/артефакт, исполнитель, дата и ограничение. Не заполнять заранее. Критические проверки не пропускать. Go — доказательства и отдельное согласие на ограниченный кодовый пилот; Conditional Go — только названный безопасный режим и срок пересмотра; No Go — остановка автоматизации, обычный PR-процесс по решению владельца. AW-G5 — отдельное решение о регулярном режиме. Все G0–G12 сохраняются.

Версия документа: v2.44

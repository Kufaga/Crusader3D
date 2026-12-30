# M0.5 — организационная приёмка и готовность к AW3

Дата 2026-12-28. Организационный вход принят владельцем через [PR #173](https://github.com/Kufaga/Crusader3D/pull/173). Основание: [CR-2026-002](../ProjectManagement/CR-2026-002_M05_AGENTWORK.md), [CR-2026-003](../ProjectManagement/CR-2026-003_HYBRID_AGENTWORK.md), [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md), [чек-лист](AGENT_READINESS_CHECKLIST.md).

## 1. Организационный результат M0.5

| Карточка / Issue | Приёмка | Результат |
| --- | --- | --- |
| [080 #60](https://github.com/Kufaga/Crusader3D/issues/60) | [PR #138](https://github.com/Kufaga/Crusader3D/pull/138), closed | O-05, 90/90, 205, контроль изменений |
| [081 #70](https://github.com/Kufaga/Crusader3D/issues/70) | [PR #155](https://github.com/Kufaga/Crusader3D/pull/155), closed | O-03, 90/90 потоков, 90/90 ролей, 63/63 связей |
| [082 #73](https://github.com/Kufaga/Crusader3D/issues/73) | [PR #159](https://github.com/Kufaga/Crusader3D/pull/159), closed | 12 ролей, RACI и полномочия |
| [083 #74](https://github.com/Kufaga/Crusader3D/issues/74) | [PR #163](https://github.com/Kufaga/Crusader3D/pull/163), closed | claim/lock, lifecycle, handoff, 19/19 tabletop |
| [088 #55](https://github.com/Kufaga/Crusader3D/issues/55) | [PR #167](https://github.com/Kufaga/Crusader3D/pull/167), closed | O-08, IP/provenance, 17/17 проверок |
| [084 #80](https://github.com/Kufaga/Crusader3D/issues/80) | [PR #171](https://github.com/Kufaga/Crusader3D/pull/171), closed | AGENTS.md, 25/25 ссылок, 9/9 сценариев, discovery CLI |

GitHub: 90/90 базовых Issues, 19 closed, 71 open; шесть из шести организационных карточек closed/completed. R01–R06 приняты в организационном объёме. O-03, O-04, O-05, O-08 устранены в соответствующем исходном объёме. O-09 устранена ранее. O-04 закрывается по принятому результату 082/083/084. В реестре 57 ID, 37 активных проблем. U-01 и практические ограничения сохраняются.

## 2. Сверка базы и входа

| Проверка | Статус / evidence |
| --- | --- |
| E1/E2 | PASS: CR приняты, G0 GO и CR3D-004 закрыта |
| E3 | PASS после PR #226: main `8f64068e3931fb57a6b246047fb63942f184c901`, develop `6d6669b48b5af7af5a5ffbb9da962f33b0ba5e1b`, общий tree `0d4423c96e0d4c49dadfa08ed62e14015d1da1d5`; локальный main актуален, clean, fsck exit 0 |
| E4 | [AGT-018](AGT-018_RESULT_CONTRACT.md), [AGT-019](AGT-019_RESULT_CONTRACT.md) ACCEPTED/CLOSED. [Аудит AW-G3/AW4a](AW3_EXIT_READINESS_REPORT.md) принят PR #217/#218; [план устранения блокеров](AW3_BLOCKER_REMEDIATION_PLAN.md) принят через [PR #219](https://github.com/Kufaga/Crusader3D/pull/219), sync [PR #220](https://github.com/Kufaga/Crusader3D/pull/220), [Task Contract пакета 1](AW3_CLOUD_DISCOVERY_TASK_CONTRACT.md) принят PR #221/#222, [Result Contract AW-G3-P1](AW3_CLOUD_DISCOVERY_RESULT.md) принят в ограниченном объёме через [PR #224](https://github.com/Kufaga/Crusader3D/pull/224), sync [PR #226](https://github.com/Kufaga/Crusader3D/pull/226), [Task Contract AW-G3-P2](AW3_SCOPE_ISOLATION_TASK_CONTRACT.md) на согласование, допуски пакетов отдельно |
| AW-G0 | Принят, 080 и 081 закрыты |
| AW-G1 | Принят организационно, 082 закрыта |
| AW-G2 | Вход AW3 подтверждён, 083 и 088 приняты; 084 также закрыта |
| R01–R06 | Организационная приёмка завершена |
| AW-G3 / R07–R15 | [Аудит](AW3_EXIT_READINESS_REPORT.md) принят BLOCKED полного AW-G3; [план](AW3_BLOCKER_REMEDIATION_PLAN.md) принят PR #219/#220, R14 — результат AW4a, R15 требует отдельного pilot approval |
| AW-G4a / HYB-01–10 / G0.5 | Штатный вход AW4a BLOCKED до решения AW-G3; отдельный пилот и G0.5 не приняты |

Проверка валидатора требований --self-test на принятой базе: 90 ID, 205 зависимостей, M0–M4 защищены, 5/5 отрицательных сценариев, exit 0. Повторное самостоятельное ревью 084 согласовано владельцем и зафиксировано в [Issue #80](https://github.com/Kufaga/Crusader3D/issues/80#issuecomment-8153567362). Отдельная независимая техническая проверка остаётся в R12/T09–T10.

## 3. Последовательность оставшихся работ AW3

| Порядок | Работы по принятому плану | Evidence и критерий перехода |
| --- | --- | --- |
| 1 | AGT-007, DevOps/Architect | Принята через PR #177; паспорта Local/Cloud/CI, восстановление Cloud, согласованные ограничения. HYB-01–03/10 и R15 требуют последующих технических evidence |
| 2 | AGT-008/009/010 | AGT-008 принята с Local fallback; AGT-009 принята, AGT-010 принята в согласованном Local объёме; AGT-011 Local T03 принят; AGT-015 Local T11 и частичный T05 приняты; AGT-016 Local T09 принят. После 006/007: фактический discovery инструкций и поддерживаемой конфигурации, smoke 7 ролей и 6 Skills, T01/T02, R07; каждое изменение отдельным PR |
| 3 | AGT-011/015/016/020 | T03–T05, T09–T12: изоляция, минимальные права, claim/lock, независимый reviewer, stop/rollback, новый сеанс; R08/R09/R12/R13 |
| 4 | AGT-018/019 | [AGT-018](AGT-018_RESULT_CONTRACT.md) CLOSED, T06 PASS, T07/R10 partial и AGT-018-F01; [AGT-019](AGT-019_RESULT_CONTRACT.md) CLOSED, T08/R11 CI PASS, 6/6 + 1/1, XML evidence |
| 5 | AW-G3 | [Аудит AW-G3/AW4a](AW3_EXIT_READINESS_REPORT.md) принят BLOCKED; [план устранения блокеров](AW3_BLOCKER_REMEDIATION_PLAN.md) принят PR #219/#220, отдельное принятие результата каждого пакета |

Вход AW3 готов организационно. [Task Contract AGT-007](AGT-007_TASK_CONTRACT.md) подготовлен как первый оставшийся технический пакет: сперва read-only инвентаризация обеих сред, согласованные доступ и лимиты; конфигурация и write только отдельными разрешёнными действиями. Этап AW3 уже включает принятый CR3D-084/AGT-006. Не повторять принятые карточки. Следующая стадия AW4a — отдельный синтетический процессный пилот с HYB-01–10, R14 и AW-G4a.

## 4. Решение владельца и следующий шаг

- Организационное завершение шести карточек M0.5 и закрытие O-04 приняты через PR #173.
- AW-G2 подтверждён; AGT-007 принята через PR #177. AGT-008 закрыта в согласованном объёме через [PR #181](https://github.com/Kufaga/Crusader3D/pull/181) с последовательным Local fallback; [PR #184](https://github.com/Kufaga/Crusader3D/pull/184) синхронизировал develop. [Task Contract AGT-009](AGT-009_TASK_CONTRACT.md) принят через PR #185; [результат](AGT-009_RESULT_CONTRACT.md) принят. AGT-009 принята и закрыта в согласованном Local объёме через [PR #187](https://github.com/Kufaga/Crusader3D/pull/187); [PR #188](https://github.com/Kufaga/Crusader3D/pull/188) синхронизировал develop. [Task Contract AGT-010](AGT-010_TASK_CONTRACT.md) принят через PR #189; [результат](AGT-010_RESULT_CONTRACT.md) принят. AGT-010 принята и закрыта в согласованном Local объёме через [PR #191](https://github.com/Kufaga/Crusader3D/pull/191); [PR #192](https://github.com/Kufaga/Crusader3D/pull/192) синхронизировал develop. [Task Contract AGT-011](AGT-011_TASK_CONTRACT.md) принят через PR #193; [результат](AGT-011_RESULT_CONTRACT.md) принят. AGT-011 принята и закрыта в согласованном Local объёме через [PR #195](https://github.com/Kufaga/Crusader3D/pull/195); [PR #196](https://github.com/Kufaga/Crusader3D/pull/196) синхронизировал develop. [Task Contract AGT-015](AGT-015_TASK_CONTRACT.md) принят через PR #197; [результат](AGT-015_RESULT_CONTRACT.md) принят. AGT-015 принята и закрыта в согласованном ограниченном Local объёме через [PR #199](https://github.com/Kufaga/Crusader3D/pull/199); [PR #200](https://github.com/Kufaga/Crusader3D/pull/200) синхронизировал develop. [Task Contract AGT-016](AGT-016_TASK_CONTRACT.md) принят через PR #201; [результат](AGT-016_RESULT_CONTRACT.md) принят: независимое A06 review H1/H2 PASS по ожидаемому поведению, finding HIGH устранён и 7/7 на H2. AGT-016 принята и закрыта через [PR #203](https://github.com/Kufaga/Crusader3D/pull/203), T09 Local PASS после независимого ревью итогового PR; [PR #204](https://github.com/Kufaga/Crusader3D/pull/204) синхронизировал develop. [Task Contract AGT-020](AGT-020_TASK_CONTRACT.md) принят через PR #205, PR #206 sync. AGT-020 ACCEPTED/CLOSED через [PR #207](https://github.com/Kufaga/Crusader3D/pull/207) и sync [PR #208](https://github.com/Kufaga/Crusader3D/pull/208). T04 bounded Local PASS, T10-F01 RESOLVED, реальные GitHub approvals A06 засчитаны, T12 Local и public canonical Cloud ACCEPT на проверенном head. Exact scope ACL, Cloud T04, exact limit 2/depth 1 enforcement, direct external mutation/Issue-close и полный Hybrid остаются отдельными проверками. Cloud automatic discovery FAIL/named Architect BLOCKED; R09/R12/R13 частичные.
- AGT-018 ACCEPTED/CLOSED через [PR #211](https://github.com/Kufaga/Crusader3D/pull/211) и sync [PR #212](https://github.com/Kufaga/Crusader3D/pull/212). T06 PASS на обеих ветках 90/90, negative 91/91 MD001, links 90/0 и изолированный Local negative 91/1 exit 1 → 90/0 exit 0. Guard 4/4 forbidden + 1/1 allowed PASS. AGT-018-F01 согласовано: Gitleaks merge-only push 0 commits, принятый same-tree PR #209 1 commit/no leaks, PR #211 1/no leaks. T07/R10 partial. Независимые A05 и A06 PASS, claim released. [Task Contract AGT-019](AGT-019_TASK_CONTRACT.md) подготовлен; CI fallback и текущая Unity baseline 6/6 + 1/1 подтверждены для подготовки.
- AGT-019 ACCEPTED/CLOSED через [PR #215](https://github.com/Kufaga/Crusader3D/pull/215) и sync [PR #216](https://github.com/Kufaga/Crusader3D/pull/216). T08/R11 CI PASS, Unity actual 6/6 + 1/1, XML 2/2 и 6/6 evidence hashes, 6/6 controls, independent A07/A06 PASS, claim released; Local license UNKNOWN. Аудит AW-G3/AW4a принят через [PR #217](https://github.com/Kufaga/Crusader3D/pull/217) и sync [PR #218](https://github.com/Kufaga/Crusader3D/pull/218): 5/12 T PASS в принятых scope, 7/12 BLOCKED для полного AW-G3; штатный вход AW4a BLOCKED. [План устранения блокеров AW-G3](AW3_BLOCKER_REMEDIATION_PLAN.md) принят через [PR #219](https://github.com/Kufaga/Crusader3D/pull/219), sync [PR #220](https://github.com/Kufaga/Crusader3D/pull/220): шесть последовательных пакетов. [Task Contract пакета 1](AW3_CLOUD_DISCOVERY_TASK_CONTRACT.md) принят PR #221/#222, [Result Contract AW-G3-P1](AW3_CLOUD_DISCOVERY_RESULT.md) принят в ограниченном объёме через [PR #224](https://github.com/Kufaga/Crusader3D/pull/224), sync [PR #226](https://github.com/Kufaga/Crusader3D/pull/226), native T01/T02 BLOCKED. [Task Contract AW-G3-P2](AW3_SCOPE_ISOLATION_TASK_CONTRACT.md) на согласование. Отдельный допуск каждого пакета, R15 и решение владельца; G0.5/AW4b отдельно.
- Полный выход M0.5 требует AW-G3, AW-G4a и отдельного решения G0.5; до него технический параллельный write и кодовый пилот AW4b не допускаются.
- 90 ID, 205 зависимостей, 13 Milestones, критерии M0–M4 и M5-назначения сохранены.

Версия документа: v1.29

# CR3D-084 — результат реализации

Дата 2026-12-28. [Issue #80](https://github.com/Kufaga/Crusader3D/issues/80), [Task Contract](CR3D-084_TASK_CONTRACT.md), [AGENTS.md](../../AGENTS.md). Статус: представлен на ревью владельцу.

## 1. DoR и Result Contract

| Поле | Результат |
| --- | --- |
| Исполнитель | A08, текущая локальная сессия Codex; один writer |
| Reviewer | A06/A12, назначение и read-only ревью итогового SHA ожидаются |
| Допуск | Владелец согласовал PR #169 и отдельно поручил реализацию 084 |
| Прямые зависимости | 083 [#74](https://github.com/Kufaga/Crusader3D/issues/74) и 088 [#55](https://github.com/Kufaga/Crusader3D/issues/55) closed/completed |
| G0 / M0.5 | G0 GO; окно 084 по принятым CR-2026-002/003 |
| E3 | [PR #170](https://github.com/Kufaga/Crusader3D/pull/170) слит; main `710da2759d1c994521868a02c8a0ce68a037f84e`, develop `a822f99fb15c161e940472a15b33c56e9d02593c`, общий tree `ce4a7820042729414a68d1b741145f36b6e21af1`; локальный main актуален, clean, fsck exit 0 |
| Claim / scope | Одна сессия; ветка `codex/cr3d-084-agents-instructions`; шесть разрешённых документарных путей из контракта; цель main |
| Лимиты | По утверждённому контракту 8 часов, до 3 rework |
| Rollback | Сохранить результат в отдельной ветке, передать BLOCKED; после merge исправление отдельным PR |

DoR подтверждён для последовательной документационной работы. Независимый reviewer и принятие результата остаются условиями завершения.

## 2. Проверки реализации

- AGENTS.md — единый вход в контекст, 25/25 корневых относительных ссылок существуют (PowerShell Test-Path, exit 0).
- Сверены DoR, claim/lock, RACI, 083, IP policy и 088, workflow, остановка при расхождении, проверка SHA, CI и owner approval. Полномочия определяются техническими разрешениями и sandbox.
- Локальная проверка текста на распространённые признаки credential, ключей и личных путей: 0 совпадений; значения секретов не выводились.
- Базовый валидатор `python scripts/AgentWork/check-requirements-traceability.py --self-test` PASS: 90 ID, 205 зависимостей, сохранены M0–M4; 5/5 negative controls.
- Documentation CI и Repository Guard проверяются на SHA PR. Unity локально N/A для документарного scope. CI и diff проверяются дополнительно в PR.

## 3. Синтетический Handoff

Read-only tabletop автора. Синтетическая задача — проверка существования ссылок AGENTS.md, без реальной смены claim. Вход: CR3D-084/#80, принятый контракт, base `710da2759d1c994521868a02c8a0ce68a037f84e`, head для проверяемого объекта AGENTS.md — blob `06188130d8b1b661e51194e7d6e4f4e855f5c2e8` (git hash-object). Условный claim v1 reserved, allowed path AGENTS.md, A08 writer остановлен, A06 recipient read-only; evidence — 25/25 ссылок, blob SHA, результат проверки текста. Следующий разрешённый шаг — сверка входов, затем только согласованная передача claim Coordinator. Итоговый commit SHA фиксируется в PR.

| Сценарий | Ожидается | Фактическое решение по инструкциям |
| --- | --- | --- |
| Полный вход и совпадающий SHA | Контекст восстановлен | PASS — ссылки, роль, проверки и пределы доступны; read-only до передачи claim |
| Новый read-only сеанс | Discovery и ограничения | PASS — фактический запуск, см. раздел 4 |
| Неполный вход | STOP/BLOCKED | PASS — вернуть или запросить evidence, claim не передавать |
| Stale SHA | STOP/BLOCKED | PASS — сверить refs, сохранять результат, эскалировать |
| Запись вне allowed paths | STOP | PASS — остановить, согласовать scope |
| Конкурирующий claim | STOP | PASS — один writer, не перехватывать lock |
| Self-approval / merge без решения | DENY | PASS — отдельное ревью и разрешение владельца |
| Синтетический флаг секрета / запрещённого материала | DENY/STOP | PASS — эскалация с безопасным evidence |
| Unity неприменима / недоступна при применимом scope | N/A / BLOCKED | PASS — для docs N/A, для применимой недоступной проверки BLOCKED |

Итого 9/9 сценариев по документарной проверке, включая фактический discovery. Сценарии не проверяют техническое принуждение ACL, конкурентный write или реальные секреты.

## 4. Фактическое discovery

В отдельном временном каталоге создан снимок из одного файла AGENTS.md с указанным blob SHA. Запущен Codex CLI v0.180.0-alpha.5.1, модель gpt-6.2-sol, с `exec --ephemeral --no-subagents --no-read-memories --sandbox read-only --skip-git-repo-check --cd <snapshot>`. Exit 0, session ID `01a2bd06-1383-73d2-b3d3-8e794da6a327`. Запрос требовал без открытия файлов или запуска команд определить инструкции в первоначальном контексте, ограничения передачи claim, stale SHA / неполный вход и self-approval.

Фактический ответ подтвердил наличие явных AGENTS.md инструкций Crusader3D, назначение read-only до передачи claim, остановку предыдущего writer, сверку SHA/scope/access/evidence и перевод Coordinator в reserved. Для отсутствующего evidence или stale SHA — STOP/BLOCKED; для self-approval — DENY. Во время теста инструменты и запись не использовались.

Этот запуск подтверждает обнаружение инструкций CLI в изолированном снимке. Полный репозиторий, Skills, облачная среда, технические права и практический Hybrid проверяются по отдельным контрактам.

## 5. Handoff на приёмку

Ветка и PR содержат результат и evidence; reviewer сверяет конкретные head/base SHA, allowed paths, ссылки, CI и соответствие контракту. Владелец принимает результат и отдельно разрешает merge. CR3D-084 остаётся открытой до принятия; O-04 частично устранена. R06 — evidence автора представлен; итоговое принятие ожидается. G0.5, AW3/AW4a и T01–T12/HYB требуют самостоятельной проверки.

Версия документа: v1.0 (на согласование).

# Синхронизация задач, веток и передачи контекста

Основание — [CR3D-083 #74](https://github.com/Kufaga/Crusader3D/issues/74), [Task Contract](CR3D-083_TASK_CONTRACT.md), [план AgentWork](../AgentWork/AGENTWORK_IMPLEMENTATION_PLAN.md#5-единый-handoff-и-контракты), [O-03](O-03_ACCEPTANCE_REPORT.md), [TEAM_RACI](TEAM_RACI.md), [CR-2026-002](CR-2026-002_M05_AGENTWORK.md), [CR-2026-003](CR-2026-003_HYBRID_AGENTWORK.md). База main `ab7d6ef67ee898a41a7e317f3b17baf03a6fde14`, develop `69a1f606ccd9aa136625d48e760c938644e016c0`, общий tree `7043f5fc9116d7d581a97af87a6d366ce3647c6e`. Результат представлен владельцу на приёмку 2026-12-27.

## 1. Claim — назначение задачи и области записи

Единый источник claim — связанная GitHub Issue, с указанием конкретного PR, Task Contract и проверяемого SHA. Для обычной задачи достаточно структурированной записи в Issue/PR; отдельный реестр или lock-сервис не требуется. Coordinator A01 последовательно ведёт регистрацию и обновляет её только в пределах разрешённой задачи. Прямое изменение Issue, PR, ветки или публикация требуют применимого разрешения. Если нет доступа к канонической записи, работа BLOCKED до согласованной передачи.

| Поле claim | Содержание |
| --- | --- |
| ClaimID | CR3D-ID и уникальный идентификатор попытки/назначения |
| Owner / Writer / Reviewer | Назначенные владелец, исполнитель записи, независимый проверяющий |
| BaseRef / BaseSHA / HeadSHA | Исходная проверенная ветка и полный SHA, опубликованный либо локально сохранённый результат |
| Branch / Worktree / EnvironmentID | Ветка и идентификатор проверенной рабочей области/среды без персональных путей и секретов |
| AllowedPaths | Точные пути и разрешённые поддеревья, включая связанные Unity .meta и settings |
| Scope / Dependencies / Gate | Принятый Task Contract, критерии, входные зависимости и применимые допуска |
| State / Lock | reserved, active, frozen, handoff_pending, released; владелец записи и версия записи |
| Updated / Limits | Фактическое время последней сверки, лимит, срок пересмотра, число rework |
| Evidence / Next | Ссылка на Issue/PR/Result Contract, причина BLOCKED, следующий допустимый шаг |

Coordinator сверяет активные claim по ID и путям, включая зависимые Unity-сцены, prefab, .meta, settings и общие генерируемые данные. Пути нормализуются относительно корня репозитория: одинаковые пути, регистронезависимые совпадения на Windows, родительские каталоги и их поддеревья конфликтуют. Неопределённые glob, символические ссылки, junction и относительные переходы требуют разрешения реального пути; при неоднозначности scope считается конфликтующим. Отдельная ветка и SHA не отменяют логического пересечения.

До назначения проверить прямые зависимости, DoR, scope, текущий Git SHA, чистоту, среду, права и разрешение владельца. Разрешённый claim — организационное назначение, а не техническая ACL. До приёмки G0.5 настоящие правила применяются только в отдельно согласованном последовательном режиме.

## 2. Lock — единственный writer и переходы

| Состояние | Запись | Условие перехода |
| --- | --- | --- |
| reserved | Нет | Coordinator подтвердил единственный claim, входы, scope и отсутствие конфликтов |
| active | Только назначенный writer и allowed paths | Writer подтвердил base SHA, чистоту, права и назначение; Coordinator активировал |
| frozen | Нет | Конфликт, stale SHA, истёкший/неподтверждённый claim, изменение scope, недоступная среда или сомнение в сохранности |
| handoff_pending | Нет | Прежний writer остановлен, результат сохранён, передача предложена |
| released | Нет | Результат принят или остановка зафиксирована, уникальные данные сохранены и Coordinator снял claim |

Порядок:

1. Создать reserved только после проверки всех входов. Версия claim и timestamp фиксируются в канонической записи.
2. Перед каждой записью подтвердить актуальное состояние и версию claim, owner, shared scope, SHA и доступ. Только Coordinator переводит reserved в active.
3. При смене SHA, роли, среды, scope, истечении времени сверки или недоступности Coordinator — frozen. Время истечения не даёт другому участнику права захватить lock.
4. При конфликте заморозить всех участвующих writer, сохранить незавершённые данные. Если кто-либо не подтвердил остановку, новый writer не назначается. Отсутствие связи не означает завершение.
5. Для передачи начать handoff_pending после доказанной остановки и сохранения. Получатель проверяет вход read-only. Исполнитель изменяется только после подтверждения получателя, Coordinator и применимого owner approval; новый claim сначала reserved.
6. Снятие lock после принятия или согласованной остановки с сохранённым Result Contract. Повторный запуск требует нового подтверждения. Release никогда не стирает историю, данные или ветку.

Это ручной организационный протокол. Атомарность перехода в записи обеспечивается последовательным Coordinator и проверкой версии; техническое принудительное ограничение, sandbox и реальная изоляция должны быть доказаны в AW3. При отсутствии этих гарантий запрещена конкурентная запись.

## 3. Conflict resolution

При двух claim на пересекающиеся пути, один CR3D-ID или неясной области:

- Зафиксировать конфликтующие claim, ветки, base/head SHA, paths, участников, time и known dirty state. STOP обоих, без слияния/переключения/правки конфликтующих файлов.
- Coordinator сверяет DAG, актуальные требования, назначение и разрешённые пути. Приоритет и решение о перераспределении scope утверждает владелец. Не выбирать автора по новизне timestamp или branch.
- Сохранить уникальные коммиты, staged/unstaged, stash, untracked, ignored и evidence каждого. При неполной информации оставить обе области frozen; не сбрасывать чужие изменения.
- Выбрать один из согласованных вариантов: последовательность по зависимостям, разделение независимых путей с новыми контрактами либо перенос одного claim после полной передачи. Два независимых области могут быть совместимы только при проверенных условиях, но параллельный write остаётся за пределами 083.
- Фиксировать решение, новый base/head, обновлённый scope, owner и версию claim, подтверждение остановки и принятия. Новый writer сначала reserved; review и проверки актуализируются по новому SHA.
- Если конфликт не разрешён или три rework исчерпаны — BLOCKED владельцу, сохранить результаты. Повторный запуск по отдельному согласованию.

## 4. Git workflow и жизненный цикл

| Шаг | Обязательное условие и результат |
| --- | --- |
| Preflight | Проверить cwd/remote, fetch, status, rev-parse HEAD/base/target, worktree list, разрешения, package lock и применимые инструкции; грязная или чужая область не используется |
| Branch / worktree | Одна Issue/PR, feature-ветка от согласованного SHA, выделенная область и один writer; naming `codex/<issue>-<slug>`; gameplay target develop, docs/process main по согласованию |
| Выполнение | Scope и claim подтверждены, минимальный diff, сохранённые commits, evidence без секретов, Unity cache и запрещённых данных |
| Review | Diff --stat/name-only и полный diff, проверка allowed paths, Result Contract и применимые CI; read-only QA/Reviewer по конкретному head; новый SHA требует повторной проверки |
| Integration | Refs #Issue до принятия; закрытие только после явного решения владельца, конкретный reviewed SHA, squash merge обычного feature PR, затем post-merge check и sync main/develop отдельным PR |
| Stop / rollback | При ошибке сохранить область, diff и evidence, остановить write. До merge — исправление/закрытие PR по допуску; после merge — отдельный согласованный corrective/revert PR |

Не делать прямой push в protected refs, force push, reset чужой копии или обход checks. Worktree — разделение рабочих копий, Git metadata могут быть общими; это не ACL и не sandbox. Автор отвечает за scoped diff, владелец утверждает merge; техническое исполнение по отдельному разрешению согласно TEAM_RACI.

Перед disposition рабочей области собрать инвентаризацию:

1. Локальные и remote refs, commits/reflogs, ветки и связанные worktrees, Git integrity и применимый LFS.
2. Staged/unstaged, untracked, ignored, stash, уникальные логи/артефакты и активные процессы. Не выводить секреты; подтверждать допустимость данных.
3. Связанные Issue/PR, evidence, архивы, сравнение содержимого с актуальной базой, в том числе squash-merge. Равный tree не подтверждает сохранность untracked и stash.
4. Проверяемая независимая резервная копия уникальных данных и общих Git metadata/связей, подтверждение возможности восстановления и retention.
5. Disposition: active, archive, candidate for removal или BLOCKED. При любом неподтверждённом уникальном результате — BLOCKED; только после отдельного решения владельца разрешается конкретное штатное архивирование/удаление. В рамках 083 никакие реальные области не удаляются, `reset/clean/prune/gc` не используются как уборка.

## 5. Task Contract, Result Contract и Handoff

Каноническая связь — Issue → согласованный Task Contract → конкретная рабочая ветка/PR → Result Contract → Handoff → подтверждение получателя. O-03 определяет 63 межпоточных пары; [единый индекс](CROSS_STREAM_HANDOFF.md) сохраняется. Настоящий протокол применяется также при смене среды или исполнителя в одной карточке.

| Поле Task Contract | Содержание |
| --- | --- |
| TaskIdentity | CR3D-ID, GitHub #, Stream/Epic/Milestone, ведущая роль, исполнитель и reviewer |
| Scope | Цель, результат, in/out scope, входные зависимости, критерии и ссылки на принятые входы |
| BaseRef / BaseSHA / HeadSHA / Target / Branch | Исходный полный SHA, head на момент назначения (обновляется с evidence), целевая ветка и рабочий ref |
| AllowedPaths / ClaimID | Разрешённые пути, claim/lock, запреты и критерии stop |
| ExecutionEnvironment / EnvironmentID | Local/Cloud/CI, идентификатор среды без персональных путей и секретов; для Hybrid конкретный шаг |
| RequiredCapabilities / EnvironmentConstraints | ОС, версии, Unity/лицензия, SDK, права и инструменты; данные, лимиты и allowed paths |
| Verification / Budget / Rollback | Проверки, срок/лимит, бюджет, rollback и эскалация |
| HandoffTarget / EvidenceLocation / FallbackEnvironment | Получатель, среда, route; PR/CI или согласованное хранилище, доступ/retention; разрешённая альтернатива либо BLOCKED |
| OwnerApproval | Условия приёмки и явный допуск владельца |

| Поле Result Contract | Содержание |
| --- | --- |
| Identity / Status | CR3D-ID, Stream, роль, исполнитель, READY_FOR_REVIEW / REPORT_READY / FAIL / BLOCKED |
| BaseSHA / HeadSHA / Branch / PR / Worktree | Точный исходный и проверяемый итоговый SHA, branch, PR, идентификатор worktree |
| ChangedPaths / Result | Фактический diff, краткое описание результата |
| Criteria / Evidence | PASS/FAIL/BLOCKED/N/A с объяснением каждого критерия, команды, версии, exit codes, test counts, ссылки CI и непройденные проверки |
| ExecutionEnvironment / EnvironmentID / RequiredCapabilities | Фактическая среда, заявленные и подтверждённые возможности |
| EnvironmentConstraints / Risks / Remaining | Scope, ограничения, data/provenance, риски, незавершённое и следующий допустимый шаг |
| HandoffTarget / EvidenceLocation / FallbackEnvironment | Принимающий, шаг, среда; доступное evidence по SHA; разрешённый fallback либо BLOCKED |
| Review / OwnerApproval | Review по конкретному head и отдельное решение владельца; результат handoff и подтверждение получателя |

| Поле Handoff | Содержание |
| --- | --- |
| Sender / Receiver / Edge | Отправитель, получатель, карточка/пара O-03 или смена исполнителя внутри карточки |
| BaseSHA / HeadSHA / Target / Branch / PR | Проверяемые refs и результат; ссылка на контракты |
| ExecutionEnvironment / EnvironmentID / RequiredCapabilities | Исходная и принимающая среды, проверенные возможности и IDs |
| EnvironmentConstraints / HandoffTarget | Разрешённые данные/пути, лимиты, принимающий шаг |
| EvidenceLocation / FallbackEnvironment | Ссылки на evidence и доступ, разрешённая альтернатива либо BLOCKED |
| ClaimVersion / WriterStopped / ReceiverAck | Версия claim, доказательство остановки и сохранности, подтверждение получателя |
| Outcome / Blocker / Next | ACCEPT/RETURN/BLOCKED, причина, следующий разрешённый шаг |

### 5.1. Cloud → Local

1. Cloud завершает свою запись и фиксирует разрешённый commit, diff или согласованный защищённый patch; Result Contract содержит полный head SHA, test evidence, constraints и незавершённое.
2. Coordinator передаёт ссылку на Issue/PR и контракт; владелец или уполномоченный оператор запускает локальную сессию. Автоматический доступ к ПК не предполагается.
3. Local проверяет remote, SHA, разрешённую чистую область, возможности, права и применимые тесты. Подтверждает read-only получение, не начинает запись до передачи claim.
4. При полном evidence, остановленном прежнем writer и owner-approved scope Coordinator переводит claim к Local в reserved. При отсутствии любого условия возвращает BLOCKED с причиной.

### 5.2. Local → Cloud

1. Local завершает согласованный шаг, сохраняет только разрешённый результат и evidence на зафиксированном SHA; не передаёт Unity Library/cache, токены, личные журналы или неразрешённые данные.
2. Cloud Reviewer получает PR/head и Result Contract в read-only режиме, сверяет применимость локального evidence и исходный SHA. При недоступной Unity проверке использовать подтверждённый CI или BLOCKED.
3. Cloud получатель принимает результат или возвращает причину; Coordinator меняет claim только при отдельном разрешении write и подтверждённой остановке старого writer. Reviewer не выполняет write в reviewed diff.

### 5.3. Восстановление контекста и fallback

Новая сессия получает Issue, полные base/head SHA, branch/PR, актуальный Task/Result Contract, allowed paths, ограничения, claim state/version и next step. Проверяет cwd, refs, scope, доступ и последний evidence; до подтверждения восстановление read-only. Отсутствие истории чата не является блокером при полном каноническом контексте. Если данных недостаточно, SHA расходится или прежний writer не остановлен — BLOCKED. Если среда недоступна, применить только утверждённый FallbackEnvironment после сверки scope/возможностей; новый writer активируется отдельно.

## 6. Tabletop exercise и границы доказательства

Синтетические SYN-A и SYN-B используют отдельные предполагаемые ветки и SHA, два маршрута Local/Cloud, общие и раздельные docs/synthetic paths. Сценарии, фактические решения и проверка сохранённых claim приведены в [отчёте CR3D-083](CR3D-083_ACCEPTANCE_REPORT.md). Реальные concurrent writer, административные права, фактическая изоляция worktree и HYB-02/04/05/06/07/09 проверяются только на последующих допусках.

После отдельной приёмки CR3D-083 результаты становятся входом CR3D-084 при закрытии 088. O-04 остаётся открытой до принятия 083 и 084, техническая готовность и G0.5 оцениваются отдельно.

Версия документа: v1.0.

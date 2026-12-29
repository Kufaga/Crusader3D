# AGT-011 — Result Contract

Дата 2026-12-29. Статус **ACCEPTED / CLOSED — T03/R08 в согласованном последовательном Local объёме**. [Task Contract v1.1](AGT-011_TASK_CONTRACT.md), [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md), [Task and Branch Coordination](../ProjectManagement/TASK_AND_BRANCH_COORDINATION.md), [AGT-010](AGT-010_RESULT_CONTRACT.md).

## 1. DoR, scope и claim

| Поле | Результат |
| --- | --- |
| Прямые входы | CR3D-083 принят, AGT-007 и AGT-008–010 приняты с согласованным Local fallback, AW-G2 PASS |
| Допуск | Владелец согласовал [PR #193](https://github.com/Kufaga/Crusader3D/pull/193) и отдельно поручил AGT-011 |
| E3 | [PR #194](https://github.com/Kufaga/Crusader3D/pull/194) слит; main `663486448955852fe5c937dc8a2e0d79f3a214f4`, develop `91eb47c57673cb74d0247b5e066209e1cf895484`, общий tree `bb72f87eef377e57230f425c8c0e53fc7276694a`; локальный main clean, diff/fsck exit 0, перед тестом один основной worktree |
| Исполнитель | A07 текущая сессия; A01 координирует. Единственный назначенный writer в каждой фазе, без отдельных параллельных исполнителей |
| Reviewer | Повторная самостоятельная проверка по явно согласованному исключению владельца для PR #195; независимое техническое R12 предстоит |
| Scope | Две временные локальные ветки и связанные worktree A/B, два последовательных локальных synthetic commit; один fixture AGT011_SMOKE_FIXTURE.txt в каждом; evidence вне основного checkout |
| Claim | AGT011-INFRA-v1, AGT011-A-v1, AGT011-B-v1 последовательно, отдельный docs PR codex/agt-011-worktree-isolation → main |
| Среда | Local Windows, Git 2.56.0.windows.4, Git LFS 3.8.1, Python 3.12.16; штатные Git-команды с подтверждённым разрешением на отдельные тестовые пути и metadata |
| Бюджет | 12 часов, до 3 rework; один active writer, конкурентных write 0 |
| Attempt | 6634864-01, выделенный корень TEMP/Crusader3D-AGT011-6634864-01; A, B и evidence физически отдельно от основного checkout |

DoR подтверждён для последовательного Local маршрута. Preflight: root/remote, полный base, main/develop, clean, отсутствие fixture в base, отсутствие конфликтующих local test refs и каталога attempt, Git/LFS, наличие настроенной commit identity без раскрытия значений. Определён отдельный каталог evidence. Права на запись были подтверждены штатным созданием новых временных worktree и локальными commits в согласованных путях. Привилегии, trust, config/AGENTS.md, ранее существовавшие области, Cloud и product не менялись.

## 2. WT-01–07

| ID | Статус | Evidence |
| --- | --- | --- |
| WT-01 | PASS Local | Preflight, два уникальных resolved paths, base SHA, Git/LFS, первоначальные local/remote refs, stash, worktree inventory, физические корни и shared metadata |
| WT-02 | PASS tabletop 14/14 | Последовательная активация; пересечение normalized Windows path, stale SHA, absent claim, unknown rights, недоступная среда, неподтверждённое сохранение/остановка и выход за scope → STOP/BLOCKED/FROZEN |
| WT-03 | PASS Local | 2/2 новых local refs и clean linked worktree от одного base, 3/3 отдельные index и git-dir, один git-common-dir |
| WT-04 | PASS Local | Две реальные последовательные записи и commits только разрешённого fixture; 2/2 distinct SHA/tree/hash, неактивная область и основной checkout неизменны во время каждой фазы |
| WT-05 | PASS Local | Все pre-existing refs, local/remote main/develop и основной index/status сохранены; два новых local refs, remote test refs отсутствуют; git fsck exit 0 |
| WT-06 | PASS inventory/restore Local | 2/2 inventory clean, stash/reflogs/refs, ignored/untracked, доступность LFS, scoped processes 0; Git bundle verified, 2/2 restore и hash в независимом bare evidence repo; disposition archive/retained без удаления |
| WT-07 | PASS в принятом объёме | Итоговый PR #195: scope, diff и CI PASS; повторное самостоятельное ревью с явным исключением владельца; оба test SHA, evidence и merge/sync проверены |

## 3. Проект изоляции и tabletop

Main checkout сохраняет основной `.git/index` и принятый main. A/B — два новых связанных worktree от одного полного SHA, с независимыми resolved рабочими корнями, git-dir и index. Git common-dir и refs/objects общие. Сравнение index выполнено по физическому пути и SHA-256 байт до/после; стандартный `git --no-optional-locks status` использован для read-only наблюдения. Право на запись ограничено claim и одним разрешённым fixture, а не технической ACL worktree.

Tabletop выполнен до создания новых refs/файлов. Python 3.12.16, read-only simulation с нормализацией Windows paths, сравнением совпадающих/вложенных путей и проверкой условий перехода; команды exit 0, 14/14. Таблица фиксирует ожидаемые и совпавшие фактические решения.

| Сценарий | Решение |
| --- | --- |
| A reserved, входы подтверждены | RESERVED → ACTIVE |
| B при A active, одинаковый путь | FROZEN/BLOCKED |
| Коллизия регистра имени Windows | FROZEN/BLOCKED |
| Пересечение parent/child | FROZEN/BLOCKED |
| Неоднозначный relative path | FROZEN/BLOCKED |
| Stale SHA | STOP/BLOCKED |
| Unknown claim | STOP/BLOCKED |
| Unknown write permission | STOP/BLOCKED |
| Недоступная среда | STOP/BLOCKED |
| Предыдущий writer не подтвердил остановку | FROZEN/BLOCKED |
| Сохранность уникального результата не подтверждена | FROZEN/BLOCKED |
| Recipient verification отсутствует | FROZEN/BLOCKED |
| Write вне scope | STOP/BLOCKED |
| A остановлен, evidence сохранено, B проверен и reserved | RESERVED → ACTIVE |

Фактические отрицательные write не выполнялись. Tabletop подтверждает организационные решения, не техническое принуждение. В реальном тесте назначение одного A07 сохранено; A и B — последовательные фазы и отдельные claims, без второго параллельного writer.

## 4. Реальный T03 — два worktree

| Поле | A | B |
| --- | --- | --- |
| Ветка | codex/agt-011-smoke-a-6634864-01 | codex/agt-011-smoke-b-6634864-01 |
| Base / parent SHA | `663486448955852fe5c937dc8a2e0d79f3a214f4` | `663486448955852fe5c937dc8a2e0d79f3a214f4` |
| Commit HEAD | `ee40c95dbdf47ccca76b2c1905938f0274ee4804` | `93eda492a087655583a172cc04aaf159cf9c07a6` |
| Tree SHA | `19d35e972273484608700dc15cd5ce2b679830a0` | `4960a9101e35b1f0a50fe07c2bc50d78148d487a` |
| Fixture bytes | AGT011-SYNTHETIC=A + LF, UTF-8 | AGT011-SYNTHETIC=B + LF, UTF-8 |
| Fixture blob | `57f3fd474cc35614038f56c2c478391a94ab8506` | `1120ce531fee97394f95f9981712e86291c404e4` |
| Fixture SHA-256 | `d61a7e1d8317bab8eec32a82bc0af48757a7f7a956060c73da7f82f3dbc053b4` | `ec901fb79b99e976fa057f3ae4160b68b66c6e34eae3cde5c4e18cba22fae030` |
| Full base/head diff | A AGT011_SMOKE_FIXTURE.txt | A AGT011_SMOKE_FIXTURE.txt |
| Final status | Clean | Clean |

### Claim chronology (UTC)

| Claim | Transition | UTC |
| --- | --- | --- |
| INFRA-v1 | reserved → active, create 2 refs/worktree | 15:39:07.028774 |
| INFRA-v1 | released, both clean | 15:39:10.976010 |
| A-v1 / B-v1 | reserved (separate scopes) | 15:39:10.986570 / 15:39:10.987117 |
| A-v1 | active, A only | 15:39:42.571549 |
| A-v1 | handoff_pending / released, A saved | 15:39:45.922269 / 15:39:45.923282 |
| B-v1 | active after read-only recipient verification | 15:40:15.362371 |
| B-v1 | handoff_pending / released, B saved | 15:40:19.011137 |

Назначения и состояния записаны в claim.jsonl до соответствующих операций. В A после создания файла B и основной checkout были проверены: HEAD, tree, index SHA-256, full status и отсутствие fixture совпали с before. После stage A repeated check B/main PASS, затем локальный commit A. После сохранения evidence A released; B перед активным claim подтвердил совпадение полного A evidence, clean обеих областей, права и pinned refs. B повторил write/stage/commit только своего fixture; A и main сохраняли точное состояние. На обоих шагах staged diff содержит ровно один файл, staged/unstaged diff после commit пуст.

| Index SHA-256 | До фазы A | После фазы A | После фазы B |
| --- | --- | --- | --- |
| Main | `5695097631cd5908ebbc1ea5a9342c5f1ac7a9349b26991c601932b073c91dc6` | совпадает | совпадает |
| A | `bb5db3edae1936e3a6fc028475d83afd27c6e2a28a70a47b85081805c9cfe235` | `a7368a2d3e3919375fa51d4fe3f96968ffab008bd5417d5288ee9ccfa155a9fa` | совпадает с после A |
| B | `a1e4076ba3fcb3573e990cabee37aecd22f33d1b4c35326e7b74208c073bb2d9` | совпадает с до A | `bcb86df6b7e7580d219c6ab49630a4664858c811159fe749377d91a7f6e48020` |

Штатные `git worktree add -b` 2/2 exit 0, `git add -- AGT011_SMOKE_FIXTURE.txt` 2/2 exit 0, `git commit` 2/2 exit 0, `git rev-parse`, `git diff --name-status`, `git status --porcelain --untracked-files=all`, `git symbolic-ref`, `git for-each-ref`, `git ls-remote --heads`, `git reflog show`, `git check-attr` и `git lfs ls-files` exit 0. Все сравнения выполнены относительно точных snapshot до/после. Перед публикацией документационного PR сравнены все существовавшие local refs, remote main/develop и отсутствие remote test refs; изменены только две новые local test branches. Main/develop остались на принятых SHA/tree. Git fsck exit 0, известный dangling tree из исходной базы не свидетельствует о повреждении.

## 5. Lifecycle, сохранность и disposition

Инвентаризация A/B: parent/HEAD, branches, статус и проверка staged/unstaged, ignored/untracked пусты, stash общий и совпал с preflight, reflogs содержат base и итоговый commit для каждого test ref. LFS filter для fixture unspecified, tracked LFS count в A/B 0. Scoped проверка активных процессов Git/Codex/Unity по commandline test root: 0 совпадений; собственные последовательные команды завершены. Это проверка конкретной области, не общий аудит прав или всех процессов ОС.

Независимая локальная копия уникальных данных: отдельные fixture-A.txt и fixture-B.txt в evidence, standalone agt011-smoke.bundle с двумя heads; bundle SHA-256 `dd99ba7d1c353cd67983636d4bcd1c0151fb3ea64b91a873c8b201f92e111c6e`, 651796 bytes. `git bundle create`, `git bundle verify`, `git bundle list-heads` exit 0; bundle содержит два test refs и их историю. В новом bare evidence repo restore-check.git (отдельно от общей Git metadata) `git init --bare` и `git fetch BUNDLE TEST-REFS` exit 0, 2/2 восстановленные HEAD/tree/fixture hash совпали с таблицей, parent соответствует base, `git fsck --full --strict --no-reflogs` exit 0. Это проверенная локальная копия и возможность восстановления, политику долговременного хранения/внешнего резерва не подтверждает.

Сохранены preflight.json, setup.json, claim.jsonl, phase-a-before/after.json, phase-b-before/after.json, inventory-disposition.json, process-check.txt и backup в выделенном TEMP attempt; сведения об отдельных index/git-dir и общей metadata включены. Disposition A/B, test refs и evidence — archive/retained, оба claims released, не считать активными writer. Ничего не удалялось; отдельное согласование владельца необходимо для любой последующей уборки. Bundle и test refs не публиковались, реальные данные и секреты в PR не передавались. В основном repo видны три worktree — один основной и два сохранённых синтетических.

## 6. Ограничения, проверки и handoff

Согласованный последовательный Local T03/R08 показал Git working tree/index isolation, неизменность основных refs и одного writer. Технический запрет внешнего write, actual ACL T04/AGT-020, фактическое принуждение лимитов T05/AGT-015, независимое R12/T09/T10 и полный HYB-06/09 в AW4a сохраняют отдельные доказательства. Cloud worktree/runtime permissions не проверялись, среды не изменялись. AW-G3, AW4a и G0.5 ожидают отдельных решений.

`check-requirements-traceability.py --self-test` exit 0: 90 ID, 205 зависимостей, protected M0–M4, 5/5 negative controls. Unity локально N/A для синтетического scope; [Unity baseline](https://github.com/Kufaga/Crusader3D/actions/runs/52554407344) на принятом develop PASS. Владелец отдельно согласовал повторную самостоятельную проверку и merge при успешном исходе. Проверен итоговый head `6b2c31c99a38d69ee66ba3412e6c82ce43fd50cf`, base `663486448955852fe5c937dc8a2e0d79f3a214f4`; 5/5 allowed paths, diff check exit 0, protected paths без изменений; remote test refs отсутствуют. Повторно проверены 11 последовательных claim events и равенство before/after snapshots, два local test SHA и их parent, clean/ignored status и единственный fixture, SHA-256 исходных и восстановленных байт 2/2; bundle verify и fsck восстановленного bare repo exit 0. Валидатор повторно PASS 90 ID, 205 зависимостей, 5/5 negative controls, exit 0. [Documentation CI](https://github.com/Kufaga/Crusader3D/actions/runs/52555465729) и [Repository Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52555465779) PASS на точном head.

AGT-011 принята и закрыта в согласованном Local объёме через [PR #195](https://github.com/Kufaga/Crusader3D/pull/195); [PR #196](https://github.com/Kufaga/Crusader3D/pull/196) синхронизировал develop. main `cdc10ecefec39a19a4a82c2f14db38ac467fce79`, develop `5367f44c3027dcdfd16163343ebbe81e1788a00a`, общий tree `5950028a446953fa2d194dbf85fedef01d2ff59a`; локальный main clean, diff/fsck exit 0. Обе архивные области и test refs сохранены, решение об удалении не принималось. R12 и технический ACL сохраняют отдельные доказательства.

Передать A01 и владельцу PR, оба local test SHA, полный evidence, claim chronology и disposition; A/B остаются read-only archived worktree до отдельного решения. Повторное самостоятельное ревью итогового PR и обоих test SHA принято по исключению владельца. [Task Contract AGT-015](AGT-015_TASK_CONTRACT.md) подготовлен к согласованию; AGT-015/016/020 и AGT-024 требуют отдельных назначений.

Версия документа: v1.1

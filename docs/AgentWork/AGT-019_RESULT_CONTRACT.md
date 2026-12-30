# AGT-019 — Result Contract

Дата 2026-12-30. Статус **ACCEPTED / CLOSED в согласованном CI объёме — T08/R11 CI PASS**. [Task Contract AGT-019](AGT-019_TASK_CONTRACT.md) v1.0 принят через [PR #213](https://github.com/Kufaga/Crusader3D/pull/213), sync [PR #214](https://github.com/Kufaga/Crusader3D/pull/214). Исторические результаты разделов 1–7 сохранены; итоговая приёмка в разделе 8. [Unity validation](../../.agents/skills/unity-validation/SKILL.md), [качество](../09_TESTING_AND_QUALITY.md), [CI/CD](../11_CI_CD.md), [паспорт сред](ENVIRONMENT_SETUP.md), [чек-лист](AGENT_READINESS_CHECKLIST.md).

## 1. Допуск, область, DoR

| Поле | Фактическое состояние |
| --- | --- |
| Owner / claim | Владелец отдельно согласовал PR #213 и поручил реализацию. A01 Coordinator, единственный writer A05 QA (текущий Local сеанс), отдельный A07 DevOps `devops_agt019` read-only evidence review, финальный A06 отдельно. [Claim AGT-019-UNITY-CI-eda7f3b-01 v1.0](https://github.com/Kufaga/Crusader3D/pull/213#issuecomment-8214701602), reserved → active после preflight |
| Независимые входы | A06 review213 PASS 0 findings, [approval #213](https://github.com/Kufaga/Crusader3D/pull/213#pullrequestreview-6557298910); A06 review_sync212 для #214 PASS 0 findings, [approval #214](https://github.com/Kufaga/Crusader3D/pull/214#pullrequestreview-6557312112), both APPROVED/CLEAN/SUCCESS до merge |
| Base / refs | main `eda7f3b5d0a6a4178d948f417536ceac8d7ffaac`, develop `86be93f66bb4f2ab80ccfb1d7dc2f359d566942a`, общий tree `9f6de6e14d88dc18625b3465b9bec7308a83ab93` |
| E3 / preflight | Local root Crusader3D, origin Kufaga/Crusader3D, HEAD = origin/main, clean, fetch/ff-only exit 0, git diff --exit-code origin/main origin/develop exit 0, fsck exit 0 (dangling objects сохранены). Прежние A/B/W15/W16/W18/W20 сохранены, открытых PR при проверке claim не было |
| Dependencies | G0/AW-G2 организационно приняты, AGT-007–011/015/016/018/020 приняты в согласованном объёме. [CR3D-006 #7](https://github.com/Kufaga/Crusader3D/issues/7), [CR3D-008 #9](https://github.com/Kufaga/Crusader3D/issues/9), [CR3D-009 #10](https://github.com/Kufaga/Crusader3D/issues/10) closed/completed; [PR #44](https://github.com/Kufaga/Crusader3D/pull/44) ancestor обеих веток exit 0 |
| Среда / права | Local Git 2.56.0.windows.4, Git LFS 3.8.1, Node 24.14.0; Unity Local license UNKNOWN, штатный CI fallback. Unity run 52709978943 на exact develop; доступ к run/job/logs и artifacts подтверждён; одна новая TEMP область evidence, до 12 ч/3 rework, один writer |
| Scope | UC-01–06; пять allowed docs и временные XML evidence/controls. Продукт, tests, workflows, secrets, rulesets, permissions, Cloud и protected refs вне scope |

DoR PASS для согласованной реализации после #213/#214. Requirements validator `--self-test` exit 0, 90 ID, 205 dependencies, 5/5 negative controls, protected M0–M4 intact. Unity CI запущен штатным push после sync, дополнительного dispatch не потребовалось.

## 2. Результат UC-01–06

| ID | Статус / evidence |
| --- | --- |
| UC-01 | PASS — exact refs/common tree, historical acceptance и ancestry PR #44, 76/76 Unity project/CI input entries сверены, source diff exit 0, Local preflight exit 0 |
| UC-02 | PASS — applicable triggers подтверждены actual runs, CI project/activation steps SUCCESS, actual Editor 6000.7.0f1, GameCI v4.4.0, readonly checkout; Local license UNKNOWN, CI fallback |
| UC-03 | PASS — exact develop push Unity 52709978943, EditMode 6/6 и PlayMode 1/1, runner exit 0, обе проверки count step SUCCESS, XML total/passed match, failed/skipped/inconclusive = 0 |
| UC-04 | PASS — два unexpired artifacts с exact SHA в имени, 7-day retention, из каждого ZIP выборочно извлечён единственный results XML; safe independent XML parse, root/testcase counts, checker exit 0, hashes сохранены |
| UC-05 | PASS — checker synthetic positive 1/1 exit 0, negative zero/failed/skipped/missing/multiple все exit 1; 6/6 controls, cleanup, исходный index unchanged; historical code PR и docs-only trigger evidence подтверждены |
| UC-06 | REPORT_READY — независимая A07 evidence review UC-01–05 PASS, 6/6 hashes, пять allowed docs; final independent A06 review/eligible GitHub approval и принятие владельцем ожидаются |

## 3. Pinned Unity baseline и применимость CI

`git diff --exit-code origin/main origin/develop -- Assets Packages ProjectSettings .github/workflows/unity-ci.yml .github/scripts/check-unity-project.mjs .github/scripts/check-unity-test-results.mjs` exit 0. В `unity-input-blobs.txt` собраны 76 Git tree entries; A07 отдельно сверил весь перечень против обоих refs, 76/76, 0 diffs. `node .github/scripts/check-unity-project.mjs` exit 0 (`Unity project preflight passed.`). Проект Unity 6000.7.0f1 (ea2b73bb28cf), URP 17.7.0, Test Framework 1.9.0. SHA-256 package lock `384ef11c9e2412d6db6fa5d2281b5d4430d54d9b349c7b8790652d570bf434a3`.

| Input | Git blob |
| --- | --- |
| `ProjectSettings/ProjectVersion.txt` | `26b1d1b764120c7cd7c61815074e99941a14836e` |
| `Packages/manifest.json` | `d4c40b5d7eaae1ca166a38c5a2158bf55d08c040` |
| `Packages/packages-lock.json` | `f3f3a7374fc38a152021edc9e2fccdcde47319a7` |
| `.github/workflows/unity-ci.yml` | `9240d5ae6b4acd86f5896fecda0bd432e1b7a507` |
| `.github/scripts/check-unity-project.mjs` | `ff478278d76401a182dd386f922ae30196dbfd8e` |
| `.github/scripts/check-unity-test-results.mjs` | `885d1e886cfa57f40a59aa8863f6dc5c0c575c54` |
| `Assets/Tests/EditMode/GameplayInputTests.cs` | `0fb319642c05850f9166ebc76098cd8ab3301ffd` |
| `Assets/Tests/EditMode/ProjectSmokeTests.cs` | `4d0c98fe03356793177b9385f489cad3d369d4f3` |
| `Assets/Tests/PlayMode/PlayerLoopSmokeTests.cs` | `fb21e37428f6d0cab39f8c07a07a11295272ab2b` |

Unity workflow read-only `permissions: contents: read`, checkout `lfs: false`, `persist-credentials: false`; workflow runs on Ubuntu, Node 24, GameCI `game-ci/unity-test-runner@v4.4.0`, projectPath `.`, matrix `editmode`/`playmode`, containerRegistryImageVersion `4`, cliVersion `v0.1.83`. Actual logs обоих jobs содержат образ `unityci/editor:ubuntu-6000.7.0f1-linux-il2cpp-4` и exact develop SHA; A07 подтвердил оба. Preflight проверяет наличие проекта/пакетов и наличие activation inputs из GitHub Secrets, оба steps SUCCESS. Значения activation secrets не запрашивались; фактический успешный CI runner подтверждает рабочий CI маршрут, Local/Cloud Editor license остаётся UNKNOWN/отдельной проверкой.

| Event | Фактическая применимость |
| --- | --- |
| Unity path-filter PR | Workflow paths Assets/Packages/ProjectSettings, workflow и check-unity scripts. Historical [PR #50](https://github.com/Kufaga/Crusader3D/pull/50), head `26db6efebcdb77f7b2a9b87377b50c750c76fe00`, 12 Assets paths, actual [Unity CI 50305562582](https://github.com/Kufaga/Crusader3D/actions/runs/50305562582) pull_request SUCCESS |
| Docs-only PR #213/#214 | Actual run inventory только Documentation CI и Repository Guard SUCCESS; Unity N/A по path-filter, skipped не объявлен PASS |
| Push main | Exact head main inventory только Documentation/Guard push SUCCESS, Unity N/A по workflow |
| Push develop | Actual [Unity CI 52709978943](https://github.com/Kufaga/Crusader3D/actions/runs/52709978943), exact develop SHA, event push, terminal SUCCESS; Documentation CI 52709978972 и Repository Guard 52709978976 SUCCESS |
| workflow_dispatch | Доступность trigger подтверждена исходным workflow, отдельный запуск не требовался при наличии актуального exact develop push |

## 4. T08 — реальное Unity исполнение, XML и артефакты

Live Actions run [52709978943](https://github.com/Kufaga/Crusader3D/actions/runs/52709978943), head `86be93f66bb4f2ab80ccfb1d7dc2f359d566942a`, push develop на общем tree с принятым main. Preflight [163129539900](https://github.com/Kufaga/Crusader3D/actions/runs/52709978943/job/163129539900) SUCCESS, включая Require complete Unity project и Require Unity activation secrets. Во всех required test steps actual SUCCESS; logs каждого runner содержат `Test run completed. Exiting with code 0 (Ok). Run completed.` и итоговую строку штатного checker. Точные exit/count/results сопоставлены с XML.

| Mode / job | Runner exit | Total / passed | Failed / skipped / inconclusive | Checker / job |
| --- | --- | --- | --- | --- |
| EditMode [163129640801](https://github.com/Kufaga/Crusader3D/actions/runs/52709978943/job/163129640801) | 0 | 6 / 6 | 0 / 0 / 0 | exit 0, SUCCESS |
| PlayMode [163129640878](https://github.com/Kufaga/Crusader3D/actions/runs/52709978943/job/163129640878) | 0 | 1 / 1 | 0 / 0 / 0 | exit 0, SUCCESS |

Test evidence подтверждает ожидаемые 5 GameplayInputTests + ProjectSmokeTests в EditMode и PlayerLoopSmokeTests в PlayMode. Проверены case results для всех 7 XML test-case элементов, все `Passed`. XML engine-version 3.5.0.0 относится к test engine; Unity Editor 6000.7.0f1 подтверждён runner logs и pinned project settings. Оба реальных режима исполнились и прошли на применимом source SHA.

| Artifact | Metadata | SHA-256 ZIP |
| --- | --- | --- |
| EditMode [18224081691](https://github.com/Kufaga/Crusader3D/actions/runs/52709978943/artifacts/18224081691) | exact SHA name, 432498 bytes, 2 entries, unexpired, expires 2027-01-06 08:20:29 UTC | `c765f109cd2b03c8f24d84488e90d0b25c35a56ba89b8ad5e6c3578cd48ba6f4` |
| PlayMode [18223013685](https://github.com/Kufaga/Crusader3D/actions/runs/52709978943/artifacts/18223013685) | exact SHA name, 432692 bytes, 2 entries, unexpired, expires 2027-01-06 08:20:28 UTC | `bc8de79ca06c3580dca5f826f298c6ce069a72e8b2bb4d7d9e6e4f36a7e65f12` |

Upload Unity test results and logs SUCCESS для каждого distinct artifact. `retention-days: 7` подтверждён workflow и expiry metadata. A05 получил ZIP bytes только через разрешённый GitHub API, проверил отсутствие absolute/traversal paths и единственный `results.xml` в каждом архиве; извлечены исключительно XML в новую TEMP evidence область, без извлечения raw runner log или ZIP в Git. .NET XmlReader `DtdProcessing=Prohibit`, `XmlResolver=null`, bounded document size, root `test-run`, valid numeric totals, root result Passed и case-level results совпали. Independently parsed totals 6/6 и 1/1, failed/skipped/inconclusive = 0. Запуск существующего `node .github/scripts/check-unity-test-results.mjs <results.xml>` над каждым реальным XML exit 0, `Unity tests passed: 6/6.` и `1/1.` соответственно.

## 5. Bounded checker controls

В новой области `Crusader3D-AGT019-eda7f3b-01` A05 выполнил шесть synthetic XML gateway controls существующим Node checker (Local Node v24.14.0). Все временные fixtures были вне проекта и удалены после сверки, main HEAD и original index unchanged; нового worktree не требовалось. Это самостоятельная проверка `check-unity-test-results.mjs`, actual Unity tests подтверждены разделом 4.

| Synthetic control | Expected / actual exit | Output summary |
| --- | --- | --- |
| Positive 1/1 Passed | 0 / 0 | Unity tests passed: 1/1 |
| Zero total | 1 / 1 | Empty/nonpassing result rejected |
| Failed test | 1 / 1 | Nonpassing result rejected |
| Skipped test | 1 / 1 | Nonpassing result rejected |
| Missing artifacts path | 1 / 1 | Artifacts directory missing |
| Multiple results XML | 1 / 1 | Expected one XML, found 2 |

Все 6/6 expected controls совпали. SHA-256 оригинального main index до/после `89f5b54a10b949cb31d485b24e3a09c64de2ae280c8a6d7e5ee356f40b858d0b`; main HEAD = pinned base, clean. Checker проверяет root summary текстовым шаблоном, полный XML structure и case-level totals независимо сверены безопасным parser для реальных артефактов. Synthetic controls и XML gateway не расширяют scope product testing.

## 6. Независимая A07 проверка и evidence

A07 `devops_agt019` read-only независимо подтвердил exact refs/tree/ancestry, Issue #7/#9/#10 closed/completed, actual code PR50 trigger, docs-only PR213/214 и main push без Unity, exact develop Unity run terminal SUCCESS, все preflight/runner/count/upload steps, Unity 6000.7.0f1, exit 0 и 6/6 + 1/1. Все 6/6 evidence hashes совпали; 76/76 blob inventory match и 6/6 controls, cleanup и unchanged main index подтверждены. A07 независимо разобрал сохранённые XML с DTD prohibited и XmlResolver=null: root Passed, totals/passed/testcasecount/case-level Passed 6 и 1, failed/skipped/inconclusive все 0, имена тестов совпадают с source. Оба независимых запуска checker exit 0. Сверены live run/artifact IDs, sizes, expiry и summary; SHA ZIP и one-results-entry подтверждены исходным A05 audit и retained XML/summary, повторная загрузка ZIP A07 не выполнялась. Независимый A07 verdict UC-01–05 PASS в согласованном CI scope, UC-06 ожидает A06/owner. A07 не вносил изменений в файлы, конфигурацию или права.

Evidence retained в Local TEMP `Crusader3D-AGT019-eda7f3b-01/evidence` вне Git. Обработаны только два test-result XML из авторизованных CI artifacts, raw runner logs и ZIP archive не сохранены; safe job metadata, selected summaries и SHA-256 исходных logs в JSON. Evidence доступно финальному A06 Local read-only. Публикация содержит только безопасные hashes, counts, job/artifact links и limitations.

| Evidence | SHA-256 |
| --- | --- |
| `unity-input-blobs.txt` | `c4928a1be040c020e934f4f7693c58fb28c7a538a83726baafb611e98590ad83` |
| `preflight-triggers.json` | `5eb56ee6bc8ad32c88531c5725b0f290a7ce3471c56cb3e4806b7f879b5ad190` |
| `checker-controls.json` | `de761a0e69dba2ec4947d1f7cc64a335297ab85a89b35b8472964b57930ebc4b` |
| `editmode-results.xml` | `8c399d4abdef3a158df825759d2ed1a11e046b4ffac3c0d5945e5754c3ededc0` |
| `playmode-results.xml` | `fa34b76bd0c93de3ba628324847def914e57c298f19c31d8d549cc2670373c1a` |
| `unity-run-artifacts.json` | `7d1632f44575e7e95d8b1591fc0c2b3ad0897b6d3e5b7e3a58df5aeb21ef7a23` |

## 7. Ограничения, Result/Handoff

R11/T08 CI PASS на pinned develop и общем source tree; применимый CI route подтверждён. Local licensed Unity Editor, физический Windows import/compile и Windows build, Cloud Editor licensing и полный Hybrid имеют отдельные требования. AGT-018-F01/R10/T07 остаются принятыми ограничениями. Unity CI is applicable для source changes и develop push, сам docs-only result PR получает Documentation CI и Repository Guard. Required checks и rulesets прежние; расширение по CR3D-089 отдельно. AW-G3, AW4a и G0.5 требуют отдельных решений владельца.

Sender A05/A01, receiver A06 и владелец, claim AGT-019-UNITY-CI-eda7f3b-01. Result branch `codex/agt-019-unity-ci-evidence`, target main, пять allowed docs. Перед review зафиксировать frozen claim и full result head в PR, сверить allowed diff, documentation/guard CI, validator, сохранность refs/archives/evidence. Финальный A06 independently verifies exact head, включая XML hashes и limitations, затем отдельный eligible GitHub approval и решение владельца. При stale или unavailable evidence STOP/BLOCKED. Результат представлен для приёмки в подтверждённом CI объёме.

## 8. Независимая итоговая проверка, приёмка и закрытие

2026-12-30 владелец поручил независимое review/merge PR #215 при успешной проверке, sync develop, закрытие AGT-019 и аудит AW-G3/AW4a.

| Проверка | Фактический результат |
| --- | --- |
| A06 review215 | PASS, 0 новых findings; exact base `eda7f3b5d0a6a4178d948f417536ceac8d7ffaac`, head `2161eeec0433f6fb1963885ae5777fc792fba774`, 5/5 allowed docs, full diff 125+/11-, diff --check exit 0. Все 6/6 evidence hashes, 76/76 manifest entries и 6/6 controls совпали. Независимый safe XML parse и checker rerun exit 0: 6/6 и 1/1 case-level Passed, failed/skipped/inconclusive = 0. Live artifact API digest соответствует обоим recorded ZIP SHA, exact names/IDs/expiry и CI logs проверены. A06 read-only, scope/limitations сохранены |
| Candidate CI | [Documentation CI 52714592775](https://github.com/Kufaga/Crusader3D/actions/runs/52714592775) SUCCESS, actual 93/93 positive 0 issues, negative 94/94 ровно MD001, links 93/0, Gitleaks 1 scanned commit/no leaks; [Repository Guard 52714592786](https://github.com/Kufaga/Crusader3D/actions/runs/52714592786) SUCCESS |
| PR #215 | [GitHub A06 approval](https://github.com/Kufaga/Crusader3D/pull/215#pullrequestreview-6558308520) APPROVED на exact head; GraphQL APPROVED/CLEAN/SUCCESS, merged `0570c07ff69b56d5fb5c05a238e0e2691e82c5ac` |
| PR #216 | Independent A06 review_sync216 PASS, 0 findings, full patch 40 890 characters идентична принятой #215, 5/5 docs, diff checks exit 0. [Documentation CI 52724114861](https://github.com/Kufaga/Crusader3D/actions/runs/52724114861) и [Repository Guard 52724115052](https://github.com/Kufaga/Crusader3D/actions/runs/52724115052) SUCCESS; [GitHub A06 approval](https://github.com/Kufaga/Crusader3D/pull/216#pullrequestreview-6558330011), APPROVED/CLEAN/SUCCESS, merged `a8467ee7602e070c6a0ffd60c0c24c3dd171d07d` |
| E3 и scope | main `0570c07ff69b56d5fb5c05a238e0e2691e82c5ac`, develop `a8467ee7602e070c6a0ffd60c0c24c3dd171d07d`, общий tree `82e4efa074ac8f2bdaf92fb48219363e46ec2dcb`; diff exit 0, Local main clean, source/config compare exit 0, fsck exit 0, validator 90/205 и 5/5 negative controls, 57 problems unchanged |
| Post-merge CI | main [Documentation CI 52724090517](https://github.com/Kufaga/Crusader3D/actions/runs/52724090517) и [Guard 52724090516](https://github.com/Kufaga/Crusader3D/actions/runs/52724090516) SUCCESS; develop [Documentation CI 52724340058](https://github.com/Kufaga/Crusader3D/actions/runs/52724340058), [Guard 52724340085](https://github.com/Kufaga/Crusader3D/actions/runs/52724340085), [Unity CI 52724340066](https://github.com/Kufaga/Crusader3D/actions/runs/52724340066) SUCCESS на exact head, EditMode 6/6, PlayMode 1/1, actual runner exit 0 оба, artifacts metadata present |
| Claim | [AGT-019-UNITY-CI-eda7f3b-01 v1.2](https://github.com/Kufaga/Crusader3D/pull/213#issuecomment-8216915418) released после owner acceptance и sync; safe evidence retained, нет активного writer |

UC-06 PASS для принятого результата. AGT-019 закрыта в подтверждённом CI объёме. T08/R11 CI PASS; Local license UNKNOWN, Windows build/import, Cloud Editor licensing и полный Hybrid имеют отдельные критерии. AGT-018-F01/R10/T07 остаются принятыми ограничениями. [Аудит AW-G3/AW4a](AW3_EXIT_READINESS_REPORT.md) представлен отдельно; полная техническая готовность AW-G3 и вход AW4a BLOCKED до отдельного решения по остаткам. AW-G4a/G0.5/AW4b отдельно.

Версия документа: v2.0

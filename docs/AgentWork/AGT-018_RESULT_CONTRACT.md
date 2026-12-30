# AGT-018 — Result Contract

Дата 2026-12-30. Статус **ACCEPTED / CLOSED в согласованном объёме — T06 PASS, T07/R10 partial, AGT-018-F01 принято владельцем**. [Task Contract AGT-018](AGT-018_TASK_CONTRACT.md) v1.0 принят через [PR #209](https://github.com/Kufaga/Crusader3D/pull/209), синхронизация через [PR #210](https://github.com/Kufaga/Crusader3D/pull/210). Исторические результаты разделов 1–7 сохранены; итоговая приёмка в разделе 8. [GitHub workflow](../10_GITHUB_WORKFLOW.md), [чек-лист](AGENT_READINESS_CHECKLIST.md), [план AgentWork](AGENTWORK_IMPLEMENTATION_PLAN.md).

## 1. Допуск, область и DoR

| Поле | Фактическое состояние |
| --- | --- |
| Owner / claim | Владелец отдельно согласовал PR #209 и поручил реализацию. A01 Coordinator, единственный writer A07 (текущий Local сеанс), отдельный A05 QA `qa_agt018` read-only. [Claim AGT-018-DOCS-CI-120be87-01 v1.0](https://github.com/Kufaga/Crusader3D/pull/209#issuecomment-8213810988), reserved → active после preflight |
| Независимые входы | A06 review209 PASS 0 findings, [approval #209](https://github.com/Kufaga/Crusader3D/pull/209#pullrequestreview-6556937404); A06 review_sync208 для #210 PASS 0 findings, [approval #210](https://github.com/Kufaga/Crusader3D/pull/210#pullrequestreview-6556953217); обе проверки APPROVED/CLEAN/SUCCESS до merge |
| Base / refs | main `120be87e4dd9a5a707dce954925161960ce1870c`, develop `512876c1958c0add474f22d5db691132217aa9e2`, общий tree `8de300a34954cbfcdf700668f007bca7f97d41bb`; exact PR #209 source `ea76bc80bb8c19b0231cc898e079058e25bcc29b` имеет тот же tree |
| E3 / preflight | Local root Crusader3D, origin Kufaga/Crusader3D, HEAD = origin/main, clean, git fetch/ff-only exit 0, git diff --exit-code origin/main origin/develop exit 0, fsck exit 0 (прежний dangling tree), существующие A/B/W15/W16/W20 сохранены. Открытые PR отсутствовали при проверке claim |
| Dependencies | G0/AW-G2 организационно приняты, AGT-007–011/015/016/020 приняты в согласованном объёме. [CR3D-008 #9](https://github.com/Kufaga/Crusader3D/issues/9) closed/completed, [PR #118](https://github.com/Kufaga/Crusader3D/pull/118) merged `80d3c8cb339bdb1bb8c064ba219bb26e54413b65`, `git merge-base --is-ancestor` exit 0 на обеих ветках |
| Environment / rights | Local Git 2.56.0.windows.4, Git LFS 3.8.1, Node 24.14.0; GitHub Actions Ubuntu / Node 24.24.0, live доступ чтения run/job logs и rulesets; A05 read-only; отдельная новая временная область W, один writer, до 12 часов/3 rework |
| Scope | Только DC-01–06, пять разрешённых docs, временная синтетическая проверка ссылок в новой области. Workflow/scripts, права, rulesets, Cloud, AGENTS, требования и продукт вне scope |

DoR PASS для согласованной реализации после #209/#210. Requirements validator `--self-test` exit 0, 90 ID, 205 dependencies, 5/5 negative controls, защищённые M0–M4 intact. Результат требует независимого A06 review на опубликованном head и отдельного принятия владельцем.

## 2. Итог DC-01–06

| ID | Статус / evidence |
| --- | --- |
| DC-01 | PASS — общая база, ancestry PR #118, 187 tracked entries, 90 Markdown, CI files diff exit 0, historical check-markdown/workflow diff exit 0; claim и достоверные exact push run IDs |
| DC-02 | PASS — T06 90/90, 0 issues; negative 91/91, ровно MD001, lint exit 1 по условию скрипта, job exit 0, отдельно подтверждено A05 |
| DC-03 | PASS в реализованном coverage — оба CI links 90/0; Local isolated control 90/0 → 91/1 exit 1 → 90/0 exit 0; checker проверяет inline relative path existence для tracked lowercase .md |
| DC-04 | PASS job/Guard; coverage partial — Guard 4/4 forbidden, allowed 1/1, tracked/ignore/LFS success; Gitleaks jobs success, merge-only scans 0 commits, accepted same-tree PR #209 1 commit/no leaks; AGT-018-F01 |
| DC-05 | PASS по актуальности и применимости docs CI; T07 partial, effective rulesets подтверждены read-only, прямые protected mutations не выполнялись, Unity отдельно AGT-019 |
| DC-06 | REPORT_READY — allowed paths и checks, evidence retained; финальный независимый A06 review, итоговый GitHub approval и принятие владельцем ожидаются |

## 3. Pinned CI input и фактические runs

`git ls-files --deduplicate -- ':(icase)*.md' ':(icase)*.markdown'` и `git ls-files -- '*.md'` дали одинаковый перечень из 90 файлов. Git tree всего 187 entries. `git diff --exit-code origin/main origin/develop -- .github .gitignore .gitattributes` exit 0; проверка Markdownlint script и Documentation workflow от PR #118 до принятого main не выявила изменений. CI файлы имеют следующие Git blob IDs на обеих ветках.

| Файл | Git blob |
| --- | --- |
| `.github/workflows/documentation-ci.yml` | `279c6bfc606cf2159f96f92ecc8a74d8aa7036c5` |
| `.github/workflows/repository-guard.yml` | `103c187a0aa29749a8f3b2c2ec1ae5da3387a9f7` |
| `.github/scripts/check-markdown.sh` | `57391f6cac729a14042d01463dd6fbe7c1389261` |
| `.github/scripts/check-relative-links.mjs` | `99bc3ac3897055869f86569e49f94cf0296e12b7` |
| `.github/scripts/repository-guard.sh` | `bb5870dfc37717ffb660e55153582b04623afe5e` |
| `.gitignore` | `c1407c614c218bd0cb7c4cad23bc43ade960759e` |
| `.gitattributes` | `6416834dd54cb1571899ae565c2cab50fd7de279` |

При проверке REST run/jobs и A05 read-only сверены event `push`, `head_sha`, branch, фактическое выполнение применимых steps и terminal SUCCESS. Отдельно проверены принятие PR #118 и Issue #9; прежний дефект нулевого Markdownlint устранён, повторный фикс не требуется.

| Evidence | main exact push | develop exact push |
| --- | --- | --- |
| Documentation CI | [52704181419](https://github.com/Kufaga/Crusader3D/actions/runs/52704181419) | [52704365228](https://github.com/Kufaga/Crusader3D/actions/runs/52704365228) |
| Markdownlint | [163110522609](https://github.com/Kufaga/Crusader3D/actions/runs/52704181419/job/163110522609) | [163111117654](https://github.com/Kufaga/Crusader3D/actions/runs/52704365228/job/163111117654) |
| Relative links | [163110522569](https://github.com/Kufaga/Crusader3D/actions/runs/52704181419/job/163110522569) | [163111117496](https://github.com/Kufaga/Crusader3D/actions/runs/52704365228/job/163111117496) |
| Gitleaks | [163110522284](https://github.com/Kufaga/Crusader3D/actions/runs/52704181419/job/163110522284) | [163111117215](https://github.com/Kufaga/Crusader3D/actions/runs/52704365228/job/163111117215) |
| Repository Guard | [52704181516 / 163110522717](https://github.com/Kufaga/Crusader3D/actions/runs/52704181516/job/163110522717) | [52704365207 / 163111117155](https://github.com/Kufaga/Crusader3D/actions/runs/52704365207/job/163111117155) |

## 4. T06 — Markdownlint, links и отрицательный контроль

CI команда `bash .github/scripts/check-markdown.sh --self-test`, markdownlint-cli2 0.24.0 / markdownlint 0.42.0. На обоих exact push jobs лог подтвердил actual `Linting: 90 files`, `Summary: 0 issues in 0 files`, `Markdownlint coverage: 90/90 tracked files.` Успешный positive exit 0 обязателен для перехода к negative. Скрипт копирует индекс во временный файл, указывает отдельный `GIT_INDEX_FILE`, создаёт nested synthetic `invalid-heading.md` и добавляет только его во временный index. Negative actual 91/91, 1 issue в 1 file, ровно MD001 на строке 3. Скрипт требует lint exit 1 и MD001, затем выводит `Negative test passed: nested tracked fixture was detected by MD001; removing fixture.` Оба job и шаг lint SUCCESS; cleanup предусмотрен trap. Синтетический Markdown fixture отсутствует в принятых Git trees.

CI `node .github/scripts/check-relative-links.mjs` на обеих ветках exit 0 (step success), 90 tracked `.md` files, 0 broken. В текущем inventory обе выборки совпали; checker не проверяет все Markdown конструкции, anchors, external URLs или case-insensitive `.markdown`/uppercase extensions. Scope проверен по фактическому исходному скрипту.

Отдельная Local проверка A07 в новом worktree `codex/agt-018-smoke-120be87-01` на согласованном base. Синтетический `docs/.agt018-link-control.md` создан только в W и добавлен в копию индекса; файл и отсутствующий target не публиковались. SHA-256 fixture `57e711e78d666f339c227283f20841f527f536b3044a69c4c9da72879eac0f12`.

| Контроль | Фактический результат |
| --- | --- |
| Positive | `node .github/scripts/check-relative-links.mjs`, exit 0, 90 files, 0 broken |
| Negative | exit 1, 91 files, ровно 1 broken, fixture строка 3 |
| Restore | fixture удалён, исходный индекс восстановлен, exit 0, 90 files, 0 broken; W clean |
| Изоляция | SHA-256 исходного индекса W до/после `018b91e6a39341ad7417244beeaedc46bd213847d0d01dfe0a9878786fb569ec`; main index до/после `a10c8f9fc7b415d056fd306b927673a4931555bb89861c015bb1ccaa45f37f96`; main HEAD неизменён, clean |

## 5. T07 — Repository Guard, secret scan и правила

Оба Guard jobs выполнили три обязательных шага: Verify forbidden-path guard, Reject forbidden tracked paths, Verify ignore and LFS rules. В логах каждого job 4/4 expected rejection (`OriginalAssets/control.iso`, `Library/cache.bin`, `archive.zip`, `.env.local`), разрешённый `Assets/Crusader3D/Test/control.meta` прошёл по успешному шагу, tracked guard exit 0, ignore/LFS checks success. Guard сравнивает пути; provenance/IP и содержимое требуют своих проверок. Local запрещённые файлы не создавались.

Оба workflow имеют `permissions: contents: read`, checkout `persist-credentials: false`; Guard использует `lfs: false` для checkout, проверяет Git LFS rules. Documentation secret scanner `gitleaks/gitleaks-action@v3.0.0` использует `fetch-depth: 0`, отключены comments, artifact upload и summary. REST inventory artifacts у всех четырёх exact push runs = 0. Значения секретов не извлекались и не сохранялись.

**AGT-018-F01 — MEDIUM, coverage limitation.** Gitleaks сообщает `no leaks found`, job SUCCESS, но на обоих exact merge-only push heads фактическое число scanned commits = 0 при `--no-merges --first-parent`. Дополнительная сверка принятого PR #209 (тот же tree на трёх SHA, обе git diff comparisons exit 0) подтвердила 1 scanned commit и `no leaks found`; PR #210 merge-only sync также 0. Job status PASS, nonzero secret-scan coverage на merge-only push BLOCKED. Evidence не доказывает полное сканирование истории/дерева. Предлагается отдельная согласованная проверка/коррекция coverage и change control по CR3D-089 при необходимости; в AGT-018 изменение workflow, правил или permissions не допущено.

| Gitleaks run/job | Actual commits scanned | Result |
| --- | --- | --- |
| main 52704181419 / 163110522284 | 0 | SUCCESS / no leaks found |
| develop 52704365228 / 163111117215 | 0 | SUCCESS / no leaks found |
| [PR #209 52703572656 / 163108559816](https://github.com/Kufaga/Crusader3D/actions/runs/52703572656/job/163108559816) | 1 | SUCCESS / no leaks found |
| [PR #210 52704204685 / 163110593677](https://github.com/Kufaga/Crusader3D/actions/runs/52704204685/job/163110593677) | 0 | SUCCESS / no leaks found |

Effective rulesets 29668146 (main) и 29668199 (develop) подтверждены A01 read-only REST: active, required `guard` integration 15368, PR approval count 1, stale dismissal/last push approval/thread resolution true, bypass actors 0; strict required status checks false. A05 подтвердил фактические distinct A06 App approvals и merged SHA 209/210; прямого доступа к rulesets через его connector не было, параметры подтверждены отдельно A01. Documentation CI и Unity CI фактически запускаются по применимым events, обязательный check — guard. Прямой protected push/merge bypass negative probe не выполнялся. T07/R10 в части технического принуждения всех политик, secret coverage и расширения required checks остаётся partial. Unity local N/A для docs-only; AGT-019 отдельный scope.

## 6. Независимая A05 QA и evidence

A05 `qa_agt018` read-only независимо подтвердил DC-01/02/03/05 PASS, operational DC-04 job/Guard PASS с coverage limitation, CR3D-008 Issue #9 и PR #118 ancestry, exact branch trees и CI jobs/steps/logs, 90/90 и 91/91, MD001, links 90/0, Guard 4/4. A05 самостоятельно обнаружил AGT-018-F01, затем сверил complementary PR #209 и #210. A07 повторно проверил безопасные числовые summaries через REST logs. QA не производил writes, не участвовал в изготовлении результата и не заменяет финальное A06 review PR.

Локальная изолированная область `Crusader3D-AGT018-120be87-01`, evidence retained вне Git, без raw secret log. Числовые ci summaries, job metadata и hashes исходных логов сохранены. Список tracked Markdown и CI blob inventory доступен reviewer в Local.

| Evidence | SHA-256 |
| --- | --- |
| `ci-evidence.json` | `b9a4ecd2c7a3e6ebdf1b6062be1f3e93866706f4d23e7abd41d53d93174236e5` |
| `secret-scan-coverage.json` | `69dab18b1003d58589708c619ac1a83ebe9a0b5e01a0d89c63817f370bf9da71` |
| `link-control.json` | `151047c62053bdaa7de579150152606249c7b0f9bdac8e2eb93c16a43745ebd7` |
| `markdown-inventory.txt` | `577562a7c7fbca451d22d77738dc1596651557f861030e7de66f7438a85646d8` |
| `ci-blobs.txt` | `d41a7d002b68f4433342c203bff8d6b95fbb93976171245c6407935a83326c6b` |
| `fixture.index` (изолированная копия, локально retained) | `ea01691364bb00f8ffb157d95a3e037a99f283a61e12f2b60e138ccc00da95a1` |

## 7. Handoff и следующий шаг

Sender A07/A01, receiver A06 и владелец, claim AGT-018-DOCS-CI-120be87-01. База и scope в разделе 1; result branch `codex/agt-018-docs-ci-coverage`, target main, только пять allowed docs. W clean на pinned base, fixture removed, прежние worktrees/refs сохранены, evidence retained. Перед review зафиксировать frozen claim и full result head в PR, сверить diff, документационный CI/guard и requirements validator. При stale SHA/недоступном evidence STOP/BLOCKED. A06 должен независимо проверить exact head, включая AGT-018-F01 и границы T07/R10, затем eligible approval через отдельную идентичность App и решение владельца. Результат представлен для приёмки в проверенном объёме; полный R10/R11, AW-G3, AW4a и G0.5 требуют отдельных решений.

## 8. Независимая итоговая проверка, приёмка и закрытие

2026-12-30 владелец согласовал ограничение AGT-018-F01, поручил независимое review/merge PR #211, sync develop и закрытие AGT-018.

| Проверка | Фактический результат |
| --- | --- |
| A06 review211 | PASS, 0 новых findings; exact base `120be87e4dd9a5a707dce954925161960ce1870c`, head `6fbd65a07fbd2fc3a070cc127db4b67d2b6257e1`, 5/5 allowed docs, full diff 120+/11-, diff --check exit 0, 6/6 preserved evidence hashes. Reviewer read-only подтвердил fixture absence и W index hash; прямой Git status W в sandbox недоступен из-за ownership, отдельная A01 read-only сверка в пользовательском контексте подтвердила W clean/pinned и index SHA-256. Git trust config без изменений |
| Candidate CI | [Documentation CI 52705198244](https://github.com/Kufaga/Crusader3D/actions/runs/52705198244) SUCCESS, actual 91/91 positive 0 issues, negative 92/92 ровно MD001, links 91/0, Gitleaks 1 scanned commit/no leaks; [Repository Guard 52705198246](https://github.com/Kufaga/Crusader3D/actions/runs/52705198246) SUCCESS |
| PR #211 | [GitHub A06 approval](https://github.com/Kufaga/Crusader3D/pull/211#pullrequestreview-6557188873) APPROVED на exact head; GraphQL APPROVED/CLEAN/SUCCESS, merged `93db05af62276cc4862a2d36b85776550f1d83ef` |
| PR #212 | Independent A06 review_sync212 PASS, 0 findings, full patch 36 590 characters идентична принятой #211, 5/5 docs, diff checks exit 0, source/workflows/requirements unchanged. [Documentation CI 52707953324](https://github.com/Kufaga/Crusader3D/actions/runs/52707953324) и [Repository Guard 52707953323](https://github.com/Kufaga/Crusader3D/actions/runs/52707953323) SUCCESS; [GitHub A06 approval](https://github.com/Kufaga/Crusader3D/pull/212#pullrequestreview-6557200032), APPROVED/CLEAN/SUCCESS, merged `2771371d3b43369ceec382c3e56b34e692e8e53f` |
| E3 и scope | main `93db05af62276cc4862a2d36b85776550f1d83ef`, develop `2771371d3b43369ceec382c3e56b34e692e8e53f`, общий tree `ef466aa9de26984f5746bf8778a820d640e0a475`; diff exit 0, Local main clean, fsck exit 0 (прежний dangling tree и retained synthetic fixture blob), validator 90/205 и 5/5 negative controls, 57 problems unchanged |
| Post-merge CI | main [Documentation CI 52707931350](https://github.com/Kufaga/Crusader3D/actions/runs/52707931350), [Guard 52707931650](https://github.com/Kufaga/Crusader3D/actions/runs/52707931650) SUCCESS; develop [Documentation CI 52708141845](https://github.com/Kufaga/Crusader3D/actions/runs/52708141845), [Guard 52708141809](https://github.com/Kufaga/Crusader3D/actions/runs/52708141809), [Unity CI 52708141796](https://github.com/Kufaga/Crusader3D/actions/runs/52708141796) SUCCESS, Unity EditMode 6/6, PlayMode 1/1 |
| Claim | [AGT-018-DOCS-CI-120be87-01 v1.2](https://github.com/Kufaga/Crusader3D/pull/209#issuecomment-8214404959) released после owner acceptance и sync; W и evidence retained, нет активного writer |

DC-06 PASS для принятого результата. AGT-018 закрыта в согласованном объёме, T06 PASS, T07/R10 partial. AGT-018-F01 остаётся согласованным coverage limitation; отдельный change control по CR3D-089 при необходимости. Ни rulesets, ни workflow, ни permissions не изменялись. Полный Local Unity/Hybrid, R11, AW-G3, AW4a и G0.5 имеют отдельные критерии. Следующий разрешённый шаг — согласование [Task Contract AGT-019](AGT-019_TASK_CONTRACT.md).

Версия документа: v2.0

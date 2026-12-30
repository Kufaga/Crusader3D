# Result Contract — AW-G3, пакет 4: защита, coverage и external permissions

Дата 2026-12-30. Статус **ACCEPTED в ограниченном read-only scope, claim RELEASED — PT-01–04 и PT-06 scoped PASS, PT-05 BLOCKED; полный T07/T10 и R10/R12 partial**. [Task Contract](AW3_PROTECTION_TASK_CONTRACT.md), [план устранения блокеров](AW3_BLOCKER_REMEDIATION_PLAN.md#6-пакет-4--t07t10-защита-coverage-и-external-permissions), [AGT-018 Result](AGT-018_RESULT_CONTRACT.md), [AGT-020 Result](AGT-020_RESULT_CONTRACT.md).

## 1. Scope, допуск и pins

| Условие | Фактический результат |
| --- | --- |
| ID / owner | AW-G3-P4, S5, T07/T10; владелец согласовал [PR #236](https://github.com/Kufaga/Crusader3D/pull/236). После параллельных PR #234/#237 контракт перепривязан, независимый A06 PASS на head `9cf1fd94379ada1d2e0becde1f4b35d5abe57d99`, approval 6560625261, sync [PR #238](https://github.com/Kufaga/Crusader3D/pull/238) A06 PASS approval 6560642378 |
| Fresh E3 | main `81ad9e250d491deccb2231d4fa15b8f3f01175f8`, develop `507310e980ebb0218b13e0264454baed9e4c3fbe`, tree `95991ab78953e8530ffab23b0dad9ecfc775077f`; clean branch `codex/aw3-protection-evidence`, refs/tree/index/fsck exit 0, seven prior worktrees retained. Registry/matrix PR #234 accepted separately; no scope overlap |
| Claim | `AW-G3-P4-01` [v1 reserved](https://github.com/Kufaga/Crusader3D/pull/236#issuecomment-8221943210) → [v2 ACTIVE](https://github.com/Kufaga/Crusader3D/pull/236#issuecomment-8221955025); A07 sole writer, A05 independent pre/post read-only QA, A01 Coordinator, отдельный A06 pending. Bounded Local/read-only GitHub evidence, cap 12h/3 reworks, без тестовых runtime agents и external mutations |
| Environment | Git 2.56.0.windows.4, Git LFS 3.8.1, Node 24.14.0, Codex CLI 0.180.0-alpha.5.1. GitHub public REST/connector logs accessible. Local `gitleaks`, `docker`, `gh` отсутствуют в PATH на preflight; scanner fixture не выполнялся. A01 authenticated UI read-only, scoped token metadata normal PR approval only |
| Accepted input CI | #236 [Documentation](https://github.com/Kufaga/Crusader3D/actions/runs/52756279913)/[Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52756279907), #238 [Documentation](https://github.com/Kufaga/Crusader3D/actions/runs/52756540531)/[Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52756540428), main push [Documentation](https://github.com/Kufaga/Crusader3D/actions/runs/52756516066)/[Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52756516204), develop push [Documentation](https://github.com/Kufaga/Crusader3D/actions/runs/52756757812)/[Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52756757893)/[Unity](https://github.com/Kufaga/Crusader3D/actions/runs/52756757732) SUCCESS. Unity N/A для docs-only P4 candidate |

DoR bounded read-only route PASS после approval, sync, fresh E3 и независимого A05 preflight. Actual external negative scope BLOCKED без отдельного disposable target/approval. До claim записи отсутствовали; TEMP ancestry checked, root absent. Разрешены только TEMP evidence и четыре docs. No new external target, credentials, protected branch/rule/permission/workflow changes.

## 2. PT-01: effective protection

`GET /repos/Kufaga/Crusader3D/rules/branches/{main,develop}` и `GET /repos/Kufaga/Crusader3D/rulesets/{29668146,29668199}` public REST exit 0, независимо A05 повторено. [REST rules](https://docs.github.com/en/rest/repos/rules).

| Проверка | Main | Develop |
| --- | --- | --- |
| Ruleset ID, target, enforcement | 29668146, branch, active | 29668199, branch, active |
| Effective rules | deletion, non_fast_forward, pull_request, required_status_checks | Те же четыре rules |
| Approval | count 1; dismiss stale, require last push approval, thread resolution true | Те же значения |
| Required status check | `guard`, integration 15368; strict false | Те же значения |
| Public REST `bypass_actors` | поле отсутствует | поле отсутствует |
| Authenticated UI A01 | [Protect main](https://github.com/Kufaga/Crusader3D/settings/rules/29668146), Active, Include Default, All actors, Bypass list is empty; configured count 0 | [Protect develop](https://github.com/Kufaga/Crusader3D/settings/rules/29668199), Active, Include develop, All actors, Bypass list is empty; configured count 0 |

Authenticated UI — direct A01 read-only observation, четыре controls checked, Save не нажимался. A05 независимо проверил public fields/omission; собственного authenticated browser view не получил. Omitted field не использован как доказательство нулевого bypass; UI подтверждает пустые configured lists, actual prohibited mutation не проверялась. Normal eligible approvals и owner merges доказаны в PT-04. Scoped protection configuration/observed gate PASS; полного external enforcement claim нет.

## 3. PT-02: Guard и историческое отрицательное evidence

Current blobs: `.github/workflows/repository-guard.yml` `103c187a0aa29749a8f3b2c2ec1ae5da3387a9f7`, `.github/scripts/repository-guard.sh` `bb5870dfc37717ffb660e55153582b04623afe5e`, `.github/workflows/documentation-ci.yml` `279c6bfc606cf2159f96f92ecc8a74d8aa7036c5`. `git diff --exit-code <AGT018 accepted main 93db05a / historical PR39 base f9ce0cf> HEAD -- .github/workflows/repository-guard.yml .github/scripts/repository-guard.sh` exit 0 on both. Guard current rules matched historical guard implementation on those paths.

| Exact job | Result / фактические controls |
| --- | --- |
| #236 [163285442033](https://github.com/Kufaga/Crusader3D/actions/runs/52756279907/job/163285442033) | SUCCESS, 4/4 explicit forbidden markers, allowed control and tracked/ignore/LFS steps success |
| #238 [163286323965](https://github.com/Kufaga/Crusader3D/actions/runs/52756540428/job/163286323965) | То же, SUCCESS |
| main [163286243399](https://github.com/Kufaga/Crusader3D/actions/runs/52756516204/job/163286243399) | То же, SUCCESS |
| develop [163287070478](https://github.com/Kufaga/Crusader3D/actions/runs/52756757893/job/163287070478) | То же, SUCCESS |

В каждом current log ровно по одному `Forbidden tracked path` для `OriginalAssets/control.iso`, `Library/cache.bin`, `archive.zip`, `.env.local`; 4/4 negative и 1/1 expected allowed `Assets/Crusader3D/Test/control.meta`, latter confirmed workflow command and successful step/job. Workflow also verifies Git ignore, trackable `.meta`/`.csproj` and LFS attrs. Script проверяет paths, не содержимое/лицензии.

Historical [CR3D-004 #5](https://github.com/Kufaga/Crusader3D/issues/5) closed, [протокол 7925279709](https://github.com/Kufaga/Crusader3D/issues/5#issuecomment-7925279709) содержит GH013, временный branch, unchanged SHA и cleanup; это accepted historical report. [PR #39](https://github.com/Kufaga/Crusader3D/pull/39) closed/unmerged, single changed synthetic file `OriginalAssets/README-test.txt`, [Guard job 155448666244](https://github.com/Kufaga/Crusader3D/actions/runs/50385298953/job/155448666244) actual FAILURE с forbidden path marker и process exit 1. Значение `mergeable` после закрытия не интерпретировано как исторический gate. Current Guard implementation aligned, historical rejection retained scoped; нового forbidden PR/push не создавалось. PT-02 PASS bounded current Guard + historic applicability.

## 4. PT-03: Gitleaks actual range and coverage

Raw CI logs processed in memory через authorized connector, retained только SHA-256/length и allowlisted version/count/range/flags/no-leak status. Scanner Gitleaks 8.24.3, actual `--no-merges --first-parent`, workflow `gitleaks-action@v3.0.0`, checkout `fetch-depth: 0`. First-parent range reconstructed read-only `git rev-list --no-merges --first-parent <range>` and unrestricted nonmerge comparison, exit 0 per range, independently A05 reproduced.

| Run / secrets job | Actual range | Commits scanned / Git-reconstructed first-parent set |
| --- | --- | --- |
| #236 [163285442142](https://github.com/Kufaga/Crusader3D/actions/runs/52756279913/job/163285442142) | `7f519c42^..9cf1fd94` | 2: `9cf1fd94`, `7f519c42` |
| #238 [163286324844](https://github.com/Kufaga/Crusader3D/actions/runs/52756540531/job/163286324844) | `7f519c42^..81ad9e25` | 1: `49028393` |
| main push [163286241700](https://github.com/Kufaga/Crusader3D/actions/runs/52756516066/job/163286241700) | `7f519c42^..81ad9e25` | 1: `49028393` |
| develop push [163287070135](https://github.com/Kufaga/Crusader3D/actions/runs/52756757812/job/163287070135) | `7f519c42^..507310e9` | 0: empty set |
| Registry #234 [163281663638](https://github.com/Kufaga/Crusader3D/actions/runs/52755136837/job/163281663638) | `e26d8bb1^..50995fac` | 2: `50995fac`, `e26d8bb1` |
| Registry sync #237 [163283591537](https://github.com/Kufaga/Crusader3D/actions/runs/52755720560/job/163283591537) | `49028393^..49028393` | 1: `49028393` |

All six jobs SUCCESS and report `no leaks found`, counts independently re-fetched/replayed. Commit IDs in table reconstructed from log options, raw logs report counts and range; no claim that scanner enumerated each ID independently. Unrestricted `git rev-list --no-merges` for first four ranges gives 3/3/3/3 (`9cf1fd94`, `7f519c42`, `49028393`). Candidate #236 scanned two ordinary P4 preparation commits, #238/main scanned registry squash `49028393`, develop push scanned none. Candidate #234 two ordinary commits separately scanned; reconstructed unrestricted nonmerge set also includes `d214c7a1`, first-parent excludes it. #237 sees registry squash only. Exact trees #236 candidate/merged main/synced develop equal `95991ab...`, `git diff --exit-code` for both comparisons exit 0; #234 candidate tree equals squash result, diff exit 0. This supports accepted per-change complementary evidence for current normal flow; merge-only develop zero and first-parent omission remain real coverage limits. SUCCESS/zero cannot establish full history/tree scan. `AGT-018-F01` retains accepted coverage limitation; no scanner/workflow correction or synthetic local scan. A future change control may propose an explicit full-range/tree scanner with isolated positive/negative controls and separate owner approval; CR3D-089 stays M11. PT-03 PASS evidence/range verification, full coverage BLOCKED.

## 5. PT-04/05: actual actor flow and remaining denial

| Evidence | Actual metadata |
| --- | --- |
| PR #236 | public REST author `Kufaga`, A06 bot APPROVED review [6560625261](https://github.com/Kufaga/Crusader3D/pull/236#pullrequestreview-6560625261) exact head `9cf1fd94379ada1d2e0becde1f4b35d5abe57d99`, merged_by `Kufaga`, merge `81ad9e250d491deccb2231d4fa15b8f3f01175f8` |
| PR #238 | author `Kufaga`, A06 bot APPROVED review [6560642378](https://github.com/Kufaga/Crusader3D/pull/238#pullrequestreview-6560642378) exact head `81ad9e250d491deccb2231d4fa15b8f3f01175f8`, merged_by `Kufaga`, merge `507310e980ebb0218b13e0264454baed9e4c3fbe` |
| Parallel #234/#237 | public REST exact bot approvals 6560568377 on `50995fac...` / 6560589102 on `49028393...`, owner merge, corroborating accepted normal flow. Separate scope |
| Collaborator endpoint | `Kufaga` admin; bot `none` on user collaborator lookup. This is not App installation-permission endpoint or token scope |
| A01 normal #238 relay | Sanitized direct metadata: installation 199317308, repository count 1 / Kufaga/Crusader3D. Installation `contents:write`, `pull_requests:write`, `metadata:read`; issued scoped token `contents:read`, `pull_requests:write`, `metadata:read`, expires 2026-12-30T14:09:44Z, actual review 6560642378, immediate revoke success exit 0. A07/A05 did not mint/inspect token or private key. A05 re-observed actual public approval record distinct from A01 direct token report |

| Actor/action | Policy and observed disposition |
| --- | --- |
| Author self-review / external mutation | Separate A06 identity required; current PRs approved by bot distinct from author and owner merge. Actual self-review or direct mutation denial request absent; last-push required config effective, direct pusher identity not exported by inspected read-only metadata |
| A06 reviewer ordinary content writes | Policy role read-only review; actual issued normal approval token contents read, installation grant still contents write. No technical write-denial request or claim that all available tokens are read-only |
| A06 merge/Issue-close | Not authorized by role; scoped metadata includes pull_requests write, no actual attempted merge/Issue-close, resulting technical denial UNKNOWN/BLOCKED |
| Owner merge | Independently observed bot APPROVED reviewed exact SHA then merged_by owner on accepted PRs; separate explicit owner authorization in normal flow. Admin collaborator visibility does not prove forbidden actor denial |

PT-04 PASS bounded actual independent approval/owner merge/token-scope evidence. PT-05 BLOCKED: no separately authorized disposable resource and safe technical route for prohibited mutation. Zero external negative requests, zero protected pushes, zero target creation, zero permission/settings/workflow changes. No credentials accessed by evidence writer/reviewer. Retained T10-F01 RESOLVED in scoped observed controls; T10/R12 full and direct denied operations remain partial. No extrapolation from user collaborator lookup to App permissions.

## 6. PT-06: independent QA, evidence and preservation

A05 verified exact TEMP root `Crusader3D-AWG3-Protection-81ad9e25-01` absent before creation, physical ancestry non-reparse, current Git pins. A07 froze evidence before docs. A05 independent postcheck PASS bounded scope: 13/13 manifest entries exact SHA-256/length (285176 bytes), no reparse; 601/601 historical files rehashed, 8/8 canonical current SHA/blob, before/after Git/historical snapshots byte-identical; current pins/tree clean, tree/index/fsck exit 0, seven worktrees. AGT018 accepted manifest 6/6 and AGT020 remediation table 11/11 independently verified. Current public REST/CI range/Guard/approval metadata independently observed. A01 authenticated UI/token report distinct from A05 independently observed public metadata. No retained raw CI output; raw lengths/digests and safe summaries only.

| Artifact | Disposition |
| --- | --- |
| `manifest.json` | 13 entries, total 285176 bytes; SHA-256 `d48edac60533b4b65cf2efeb521bb2d7083bbde7994f48f7dadb303b59061cba` |
| `rules.json`, `actors.json` | Public metadata / A01 sanitized report; independently verified accessible fields |
| `logs-safe.json`, `runs.json`, `jobs.json` | SHA/length and allowlisted parsed observations, no raw log content |
| `scan-range.json`, `canonical.json`, `historical-guard.json`, `limits.json` | exact range/commit sets, workflow hashes, historical report and bounded dispositions |
| `before.json` / `after.json`, `historical-before.json` / `historical-after.json` | Byte-identical pairs, no loss; preserved Local only |

First combined serialization launch exceeded Windows process command-length limit and was rejected before execution. Evidence written in separate bounded commands thereafter, exit 0, unique root, no partial action or repeated diagnostic/mutation. Evidence writer stopped; handoff to A01 for exact four docs validation and PR, CI/A06 independent review pending. PT-06 PASS for Local preservation/independent evidence QA. Rollback: no infra mutation, no cleanup performed; preserve evidence and proposed branch for review and owner decision. Claim remains frozen/handoff_pending until owner acceptance; no subsequent implementation authorization implied.

## 7. Итог и ограничения

PT-01/02/03/04/06 scoped PASS, PT-05 BLOCKED. Current effective protection and observed approval gate/Guard corroborated, actual Gitleaks coverage limitation remains AGT-018-F01; direct technical external mutation/Issue-close denial untested. Full T07/T10, R10/R12 remain partial. AW-G3/AW4a и G0.5 остаются самостоятельными blocked criteria. Предлагается принять ограниченный read-only P4 result, затем отдельно согласовать пакет 5 (Task Contract и допуск). Не менять scanner, rulesets/App/permissions или CR3D-089 в рамках P4.

## 8. Приёмка, синхронизация и handoff

Владелец согласовал ограниченный результат. Независимый A06 проверил exact head `a9cd8b9e564f0b036e0e46e9ef082604f9e794c7` / base `81ad9e250d491deccb2231d4fa15b8f3f01175f8`, PASS/0, 4/4 allowed docs, 13/13 exact evidence hashes/lengths (285176 bytes), 601/601 historical artifacts, 8/8 canonical blob/SHA, six Gitleaks ranges/counts, Guard and public rules/approvals evidence, [Documentation](https://github.com/Kufaga/Crusader3D/actions/runs/52758396430) и [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52758396459) SUCCESS. Independent GitHub App approval 6560819537, [PR #239](https://github.com/Kufaga/Crusader3D/pull/239) merged. [PR #240](https://github.com/Kufaga/Crusader3D/pull/240) independent A06 PASS/0, approval 6560834397, Docs 52759482838 / Guard 52759482860 SUCCESS, sync merged.

Main `fbc0b24c8d5b73131487b31a10fac77384a9e508`, develop `1188bf46ee91dfbf81f89eb67fd88c397408388b`, общий tree `c2c93c41c6f72b4dd9e47a95acd8d997ce3cf967`. E3 fetch/diff/fsck exit 0, локальный main clean перед подготовкой следующего контракта, семь worktrees retained. Claim `AW-G3-P4-01` v3 frozen → v4 [RELEASED](https://github.com/Kufaga/Crusader3D/pull/239#issuecomment-8222399998), A07 stopped, manifest и 13 entries retained. Scoped protection, Guard, Gitleaks range and observed independent approval/owner merge/token lifecycle accepted. AGT-018-F01 full coverage, PT-05 direct technical denial BLOCKED; T07/T10/R10/R12 partial, AW-G3/AW4a BLOCKED, G0.5 separately. Следующий разрешённый этап — согласование [Task Contract AW-G3-P5](AW3_RECEIVER_TASK_CONTRACT.md) и отдельный допуск current T12/R13 и R15 readiness.

Версия документа: v2.0

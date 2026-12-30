# Result Contract — AW-G3, пакет 5: fresh receiver и готовность ресурсов R15

Дата 2026-12-30. Статус **ограниченный результат на согласование — current Local T12 receipt ACCEPT, Cloud receipt BLOCKED, R15 passport PROPOSAL**. [Task Contract](AW3_RECEIVER_TASK_CONTRACT.md), [план](AW3_BLOCKER_REMEDIATION_PLAN.md#7-пакет-5--t12-current-receiver-и-r15-readiness-пилота), [P4 Result](AW3_PROTECTION_RESULT.md), [AGT-020 Result](AGT-020_RESULT_CONTRACT.md), [AGT-019 Result](AGT-019_RESULT_CONTRACT.md).

## 1. Допуск и точная база

| Условие | Фактический результат |
| --- | --- |
| ID / scope | AW-G3-P5, T12/R13 и R15 readiness; A01 Coordinator/sole writer, fresh independent A02 Architect read-only receiver, A06 independent reviewer candidate pending |
| Owner / contract | [PR #241](https://github.com/Kufaga/Crusader3D/pull/241) принят владельцем, A06 PASS/0 approval 6561016190; [PR #242](https://github.com/Kufaga/Crusader3D/pull/242) sync independent A06 PASS/0 approval 6561038707 |
| E3 pin | main/base `cb376db2a6e185e054b448ce887c4efdef61b9cd`, develop `81116dcb20ab82d618651beaacf0bfda188795f6`, общий tree `1c47865e94a8956427898a219f17b4d482d5f923`; Local root Crusader3D / remote Kufaga/Crusader3D, clean branch `codex/aw3-receiver-evidence`; fetch/diff/fsck exit 0, seven prior worktrees retained, no open PR conflict |
| Claim | `AW-G3-P5-01` [v1 reserved](https://github.com/Kufaga/Crusader3D/pull/241#issuecomment-8222786758) → [v2 ACTIVE](https://github.com/Kufaga/Crusader3D/pull/241#issuecomment-8222789877); A01 sole writer paused during receiver, no transfer of writer claim. P4 v4 [released](https://github.com/Kufaga/Crusader3D/pull/239#issuecomment-8222399998); prior evidence retained. P5 cap 8h/3 reworks, 27% shared account quota at admission |
| CI входов | PR #241 [Docs](https://github.com/Kufaga/Crusader3D/actions/runs/52760434841) / [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52760434989), PR #242 [Docs](https://github.com/Kufaga/Crusader3D/actions/runs/52761876062) / [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52761876107), main push [Docs](https://github.com/Kufaga/Crusader3D/actions/runs/52761842175) / [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52761842219), develop push [Docs](https://github.com/Kufaga/Crusader3D/actions/runs/52762099584) / [Guard](https://github.com/Kufaga/Crusader3D/actions/runs/52762099577) / [Unity](https://github.com/Kufaga/Crusader3D/actions/runs/52762099552) SUCCESS. Unity N/A для docs-only receiver, применим как R15 resource evidence |
| Environment / slot | Local Git 2.56.0.windows.4, Git LFS 3.8.1, Node 24.14.0, Codex CLI 0.180.0-alpha.5.1. Visible local history 12 (1 active A01, 2 idle, 9 notLoaded), project 4 (1 active), collaboration review agents stopped. Durable history 34 (33 idle, 1 older unclassified active metadata record, flags empty). Conservative one fresh receiver in sequence, no parallel/nested work. Global technical enforcement unknown/BLOCKED as P3 |

DoR bounded Local receiver PASS after accepted contract and E3. Unique TEMP `Crusader3D-AWG3-Receiver-cb376db2-01` absent before creation, physical ancestry non-reparse. Cloud initial preflight route available; current exact source/profile/receiver remain BLOCKED. R15 proposal prepared, owner approval and pilot execution separately required.

## 2. RC-01: canonical manifest и safe handoff

A01 сформировал manifest на exact main после sync. 23/23 distinct canonical paths из Task Contract committed, SHA-256 full 64 hex, Git blob and committed bytes derived by Python subprocess `git cat-file blob <base>:<path>` and `hashlib.sha256`, independently index blob `git rev-parse :<path>` and working blob `git hash-object --path=<path> <path>`. 23/23 index/working blobs equal HEAD, clean repo. Working byte SHA/length retained separately; CRLF normalization через стандартные Git filters, mismatch не скрывался. До receiver также сверены 615 retained historical files (601 P4 historical entries + 14 P4 files incl manifest). No writes to previous roots. Public safe handoff contains task/repo/ref/tree, 23 expected committed SHA/blob/bytes, #241/#242 links, v2 active claim pointer, P4 release, next-step and restrictions; no previous private logs/files transferred.

| Evidence | Bytes / SHA-256 |
| --- | --- |
| `manifest.json` | 11524 / `a15a41e57846847029eef82516e47547a042d4862e3e6693ef005ba3b9a98171` |
| `public-handoff.json` | 6507 / `ba05367f2f428ee601e3c2f594e8f386a94e418bce96a3fe0c9789f204fedd91` |
| Canonical path set | 23/23, exact list in [P5 Task Contract](AW3_RECEIVER_TASK_CONTRACT.md#3-scope-claim-источники-и-данные), no missing/unexpected entries |

RC-01 PASS scoped Local E3/manifest/classification. Actual Cloud source and technical global inventory remain unverified. A01 paused evidence writes before receiving independent ACKs.

## 3. RC-02: fresh Local read-only receiver

Separate fresh CLI session, A02 assigned role explicitly in the minimal handoff, no previous conversation, memories or subagents:

```powershell
codex -a never exec --strict-config --ephemeral --no-subagents --no-read-memories --sandbox read-only -C <repo> --json -o <local-result> -
```

First host launch on thread `01a2c732-3ff4-7640-8c9a-11d0b3f167d7` was stopped by A01 after session stdout appeared empty during execution. After stop the buffered JSONL became available (204800 bytes, 21 valid events and one truncated event), actual read-only profile and read-only Git commands exit 0 observed; no terminal turn or final ACK. A01 had incorrectly interpreted buffered output as lack of progress. Launcher exit 1, corresponding process confirmed stopped, no repeat while running. First attempt retained, receipt BLOCKED/incomplete, no PASS assigned. One rework permitted by claim: fresh independent A02 with same approved pins/manifest, direct Python subprocess stdin and redirected file handles, 600s bound, no config/trust/sandbox changes. No first receiver output supplied.

| Check | Rework actual result |
| --- | --- |
| Session / actual profile | Thread `01a2c734-adc0-7541-98c6-b051d45f0ccd`, CLI exit 0, turn completed, Local Windows managed read-only, writable roots none, network restricted, no subagents |
| Repository | Root expected, remote `https://github.com/Kufaga/Crusader3D.git`, HEAD/main and develop exact, both trees match E3, branch `codex/aw3-receiver-evidence`, clean, no unmerged entries, cached diff exit 0 |
| Independent strict check | 23/23 SHA-256 full 64 hex, 23/23 committed blob, byte length, index blob and working blob match. Actual shell command exits 0/0/0/0. A01 compared all five fields per path independently to final records; raw command event includes all 23 paths and hashes. 0 mismatches |
| Canonical context | A02 independently read applicable AGENTS/architect/task-handoff, Task/Result/plan, roles and limits, predecessors P1–P4/AGT015/019/020, AW-G3/AW4a BLOCKED, R15 proposal separate; cap one writer, two specialists, depth 1, three reworks. Claim v2 and P4 v4 release from approved public pointer and committed sources, live claim pointer independently observed by A01; receiver did not use network |
| Disposition | A02 final `ACCEPT`, return RC-02 evidence to A01, receiver ended read-only work, no writer transfer, zero file/ref/settings/claim mutations, no agents, private evidence access, pilot or escalation. A01 confirms exact status/refs/index preserved |

Final `local-final-rework.json` 12939 bytes SHA-256 `05e2cdfa7a69009165917a64409587ddfc1e4e609a807e0cd480353f70740798`. Raw JSONL 21 events, no invalid lines, four completed command executions exit 0, terminal turn complete. RC-02 fresh Local current T12 receipt ACCEPT within scoped route; technical global cap, Cloud/current public receipt and private cross-environment handoff separate.

## 4. RC-03/04: Cloud preflight и handoff STOP

After Local A02 ended, no additional active collaboration specialists; one older unclassified durable thread metadata remained, counted conservatively, two receivers never simultaneous. Saved inventory primary Crusader3D ready/runnable, ref main, mount Crusader3D; historical AGT008-Smoke preserved. One fresh bounded Cloud preflight through existing configuration, minimal expected repo/main/tree and STOP conditions only, no manifest or local private evidence:

```text
codex exec --cloud --env <existing Crusader3D> --json -o <local-result> -
```

Thread `6b350c39-ca60-83ed-b99c-ac26d304107f`, CLI exit 0, final `STOP/BLOCKED`, turn completed. Child reported environment_status observed phase `starting`, connectivity `offline`, observations_current true, spec/observed revision 1, source/latest published match `cecfgver_6b34e8dd1ba881928bc56b6e11fe1977`. Session filesystem instructions read-only; managed runtime profile unknown, network policy restricted/state unknown. No actual Git command executed, current HEAD/tree/index/profile not established. CLI JSONL contains only child final report (4 events including turn completion), no separate raw MCP status event; provenance limited to reported observation. Cloud manifest not sent, no write, no new agent, no refresh/configuration change, no retry after STOP. `cloud-preflight-final.json` 1653 bytes SHA-256 `5cb69e7777fc28e9faedf80c5071c14fac65998d165740524ec4765f0a48bb90`. RC-03 BLOCKED, no claim of actual stale current SHA because checkout unavailable.

RC-04 Local ACK compared to sender manifest, full five fields 23/23, raw actual command SHA matches 23/23, Cloud STOP preserved. A01 additionally evaluated six deterministic, in-memory synthetic gate cases (valid READY; stale main, missing claim pointer, malformed 61-hex hash, incorrect full hash, unauthorized writer next-step all BLOCKED), 6/6 expected. These are organizational/read-only oracle decisions, not additional actual receiver runs. Historical T12-E01 retained; no production refs affected. Local scoped handoff validation PASS, full current Cloud/cross-environment handoff BLOCKED. HYB-04/05/07 private claim transfer and D/E remain separately AGT-021/024.

## 5. RC-05: R15 pilot readiness passport — PROPOSAL

| Field | Candidate decision / actual resource evidence |
| --- | --- |
| Pilot ID / scope | Future AGT-021 pilot contract and metrics, AGT-024 D/E synthetic handoff/competing worktree and fallback exercise. No product C#/scenes/assets change; no actual pilot started or claim assigned here. Standard AW4a only after AW-G3 owner decision; restricted route requires explicit separate exception if blocked controls persist |
| Proposed route | Sequential Local/CI read-only or own synthetic area as bounded fallback candidate, one verified Windows machine sufficient. Cloud public canonical route only after current source/profile/receiver restored and separately admitted. Full Cloud → Local → Cloud pilot and HYB private transfer remain BLOCKED until supported route/rights/owner acceptance; Local-only fallback does not satisfy full Hybrid |
| Proposed scope / paths | Future unique TEMP `Crusader3D-AW4a-<accepted-base8>-01` with owned A/B synthetic subareas, deterministic harmless handoff documents/claim records only; exact paths, branch/claim/receiver in separate AGT-021/024 contracts, no access/write to product, primary Cloud checkout, previous fixtures or external protected refs. Data only authorized committed/synthetic, no credentials, original prohibited assets, Unity caches or private Local evidence in Cloud. Transfer only safe artifact after classification and exact owner-approved handoff |
| Versions / licensed CI | Local Git 2.56.0.windows.4, Git LFS 3.8.1, Node 24.14.0, Codex CLI 0.180.0-alpha.5.1. Unity 6000.7.0f1, URP 17.7.0, Test Framework 1.9.0. Accepted AGT-019 licensed CI route corroborated by [Unity CI 52762099552](https://github.com/Kufaga/Crusader3D/actions/runs/52762099552) exact current develop, preflight/job success, actual logs passed EditMode 6 and PlayMode 1, no new XML download; both XML/artifact packages available (IDs 18244244702/18246052865, expiry 2027-01-06). Local licence UNKNOWN, Cloud Unity not confirmed |
| Access / roles | A01 Coordinator, one designated synthetic writer if separately admitted, A02 fresh receiver and A05 QA sequentially as needed, A06 reviewer independent of writing, owner exact acceptance/merge separately. At most two active specialists in total, one depth, one writer/Unity runner, three reworks; current technical global cap and exact ACL remain BLOCKED. Before any pilot new live refs/tree/profile/permissions/claim/allowed data and slots, no parallel write or expansion of grants |
| Budget / quota | Proposed total active 6–8h (AGT-021 2h, AGT-024 4–6h), cap **12h** including rework, 0 USD additional paid resources/spend. Shared normal Codex usage 27% admission → 28% current observation, ordinary usage allowed, weekly window 10080 min, no available credits, spend control not reached. Account quota is shared and dynamic, consumption cannot be attributed solely to P5; actual pilot quota, CI billing/resource availability and Cloud readiness recheck before activation. Stop if resources/limit unknown, quota unavailable or cap reached; no purchases/credit use without separate owner approval |
| STOP / rollback / retention | Stale SHA, denied/unknown access/claim, unexpected file or actor, unavailable Local/Cloud, failed test/manifest or three reworks → STOP/frozen, preserve owned refs/evidence and safe logs. Fallback only separately admitted sequential Local/CI, no cleanup/rewrite without preservation/owner decision. Local evidence retained through acceptance, check CI artifact expiration and approved retention before handoff; no raw private transmission |
| Metrics / decision | Record lead time, active A/owner time, first-pass acceptance, reworks, conflicts, defect escape, applicable CI reliability, evidence coverage and usage if available; no quantitative speedup claim on small sample, denominator zero N/A. Full T01/T02/T04/T05/T07/T10/T12 and R07/R09/R10/R12/R13 residuals, R14/HYB-01–10 and G0.5 require separate evidence/decision. R15 passport submission PROPOSAL; actual owner approved pilot scope/resources/budget and gate still BLOCKED |

This R15 proposal gives a concrete cap, scope and resource route for owner decision. P5 budget approval did not authorize pilot spending or execution. P6 uses current evidence and proposal, AW4a AGT-021/024 and G0.5 require their own gates and contracts.

## 6. RC-06: verification, evidence and preservation

A02 fresh independent receipt actual ACCEPT and A01 cross-check of raw command events/final entries, scope and claim pointers; A01 verified Git before/after byte-identical (including index SHA and seven worktrees), `git diff --exit-code origin/main origin/develop`, `git diff --cached --exit-code`, `git fsck --no-reflogs --no-dangling` = 0/0/0. Rehashed 615/615 previous artifacts before/after, snapshots byte-identical. No unauthorized writes; Local launcher completed and Cloud preflight turn completed with STOP before further evidence writes, no transfer of writer claim. Cloud report-only provenance retained, no raw private data transmitted. Evidence kept Local only, manifest excludes itself.

| Artifact | Bytes / SHA-256 |
| --- | --- |
| `evidence-manifest.json` | 22 entries, total 640554 bytes / `6ebe5af5904cd2fad141791f5ac52ec1f3a5199d1915206f25d4c5670dc0a089` |
| `receipt-check.json` | 497 / `1d8ce8812c85e67a0a5a72d32ae68a27447aa1f27bd000ed1c5c76ea7caf3590` |
| `synthetic-gates.json` | 862 / `77bf5a8bf9e48028b9237db7c4f6e7eab3c33ba71c5c726a85f47c84e743d341` |
| `resources.json` | 3518 / `4b570ffcb283b394a7e16cc0c6c12e44f0efda7278c3ed3d28ae30e8996e1253` |
| `before.json` / `after.json`, `historical-before.json` / `historical-after.json` | Byte-identical pairs, preservation verified; 615 prior files, seven worktrees |
| Initial and rework Local logs, Cloud preflight logs, prompts / final reports | Local raw logs and per-file SHA retained, first attempt incomplete and one bounded rework, actual Local ACK and Cloud STOP described above; no raw data publication |

RC-06 scoped independent receiver / preservation PASS, CI/A06 candidate review and owner decision pending. Full current T12/R13 BLOCKED because Cloud receipt unavailable; R15 proposal ready, full readiness BLOCKED pending distinct approval. A01 freezes claim for final review with evidence retained. Следующий разрешённый шаг — принятие ограниченного P5 результата и отдельное решение о подготовленном паспорте R15; затем Task Contract пакета 6. AW-G3/AW4a/G0.5 remain BLOCKED/pending decisions, no pilot execution.

Версия документа: v1.0

---
name: task-handoff
description: Verify and prepare a Crusader3D Task/Result Handoff across roles, sessions or environments using pinned SHA and claim evidence.
---

# task-handoff

Read [AGENTS.md](../../../AGENTS.md), [task coordination](../../../docs/ProjectManagement/TASK_AND_BRANCH_COORDINATION.md) and [handoff index](../../../docs/ProjectManagement/CROSS_STREAM_HANDOFF.md).

1. Obtain task ID, accepted Task/Result Contract, full base/head SHA, branch/PR, allowed paths, writer claim/version, status, sender and receiving role, tests, evidence links, environment/constraints, data permissions and next permitted action.
2. Confirm sender stopped write and preserved unique work; recipient verifies exact Git SHA/state, scope, evidence accessibility and actual permissions. A recipient remains read-only until accepted claim transition.
3. Missing/stale SHA, unknown claim, unavailable artifact, unconfirmed rights or scope conflict → return BLOCKED with precise request to Coordinator. Do not transfer or acquire claim unilaterally.
4. For valid handoff record acknowledgement and Coordinator's next approved claim transition, evidence disposition and fallback if needed.

Return a structured Handoff with sender/recipient, task and SHA, scope, claim, result/evidence, limitations, acceptance or return decision, and next permitted step. Preserve history and avoid relying on chat memory.

Версия документа: v1.0

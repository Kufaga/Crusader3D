---
name: task-planning
description: Prepare a Crusader3D Task Contract and DoR for a bounded CR3D or AGT assignment, including dependencies, scope and authority.
---

# task-planning

Use when asked to plan or authorize a specific project task. Read [AGENTS.md](../../../AGENTS.md), [task coordination](../../../docs/ProjectManagement/TASK_AND_BRANCH_COORDINATION.md), [Backlog](../../../BACKLOG.md), [dependency matrix](../../../docs/ProjectManagement/DEPENDENCY_MATRIX.md) and applicable [AgentWork plan](../../../docs/AgentWork/AGENTWORK_IMPLEMENTATION_PLAN.md).

1. Resolve the task ID, expected result, direct dependencies and gate against current sources. Check accepted criteria and report inconsistencies to Coordinator.
2. Pin base/head SHA, branch/target, stream, concrete writer and reviewer, current claim/lock, allowed paths and evidence. Specify constraints, test plan, fallback, rollback, budget and acceptance criteria.
3. Evaluate each DoR condition with PASS/BLOCKED and a source. Missing approval, unresolved dependency, stale SHA, unclear scope/claim or unavailable rights requires STOP/BLOCKED before write. A proposed contract is not an execution authorization.

Return a Task Contract with ID/goal, dependencies and gate, DoR matrix, responsible roles, SHA, claim, scope/allowed paths, environment, risks, checks and expected evidence, fallback/rollback, owner decision needed and next permitted action. Preserve established requirements and milestones.

Версия документа: v1.0

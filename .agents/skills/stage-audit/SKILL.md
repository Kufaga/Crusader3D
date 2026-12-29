---
name: stage-audit
description: Audit Crusader3D stage or AgentWork gate readiness against pinned checklist R/T evidence and owner-approved criteria.
---

# stage-audit

Read the applicable [AgentWork checklist](../../../docs/AgentWork/AGENT_READINESS_CHECKLIST.md), [implementation plan](../../../docs/AgentWork/AGENTWORK_IMPLEMENTATION_PLAN.md), [Roadmap](../../../docs/08_ROADMAP.md) and [risks](../../../docs/13_RISKS_AND_DECISIONS.md).

1. Identify stage/gate, accepted criteria, task IDs and exact base/head SHA; confirm current refs and evidence sources.
2. Map each applicable R/T or stage criterion to factual evidence, environment, owner decision and status PASS/FAIL/BLOCKED/N/A. Historical, partial or skipped evidence cannot establish current PASS. N/A requires the accepted applicability basis.
3. Surface unresolved requirements, missing claim or evidence, conflicting scope, stale SHA and dependency failures. Do not add new gate criteria or modify approved requirements.
4. Recommend GO only if all applicable criteria and owner acceptance conditions are met; otherwise recommend BLOCKED with the precise remaining evidence.

Return gate and pinned SHA, criterion/evidence matrix, unresolved checks and dependencies, recommendation, receiving Coordinator and next permitted owner decision. The owner separately accepts transitions.

Версия документа: v1.0

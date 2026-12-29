---
name: unity-validation
description: Evaluate applicable Crusader3D Unity EditMode and PlayMode test evidence, counts, environment and CI fallback.
---

# unity-validation

Read [AGENTS.md](../../../AGENTS.md), [quality criteria](../../../docs/09_TESTING_AND_QUALITY.md), [environment setup](../../../docs/AgentWork/ENVIRONMENT_SETUP.md) and the Task Contract.

1. Pin task ID, exact head, applicable tests and acceptance criteria. Confirm Unity Editor/package versions, license, permitted runner, evidence location and actual rights. Test output paths require an authorized claim.
2. If Local Unity is unavailable or unlicensed, use the approved CI route on the same head if available; otherwise BLOCKED. Do not run unauthorized tests or use a .NET build as Unity evidence.
3. For each required EditMode/PlayMode or other assigned test record command, version, exit code, nonzero test count, passed/failed/skipped counts and XML/log/artifact; check SHA and relevance. PASS only for actual successful applicable evidence; failures FAIL, absent or skipped required evidence BLOCKED, N/A with reason.

Return a pinned output matrix with environment, tests and counts, status, evidence, gaps, fallback and Coordinator handoff. Confirming a synthetic report is not actual Unity execution.

Версия документа: v1.0

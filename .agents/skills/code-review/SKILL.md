---
name: code-review
description: Review a Crusader3D authorized diff at a pinned head with actionable severity findings and evidence.
---

# code-review

Read [AGENTS.md](../../../AGENTS.md), [RACI](../../../docs/ProjectManagement/TEAM_RACI.md), [GitHub workflow](../../../docs/10_GITHUB_WORKFLOW.md) and applicable [quality criteria](../../../docs/09_TESTING_AND_QUALITY.md).

1. Verify review assignment, reviewer independence, exact base/head SHA, Task Contract, allowed paths and required CI/evidence.
2. Inspect complete diff, changed paths, behavior and failure paths, correctness, existing callers, test coverage and applicability. Flag scope, provenance, permission or evidence gaps.
3. Remain read-only; return BLOCKED for stale SHA or incomplete required inputs. New head requires re-review. A review of a synthetic fixture does not establish real independent reviewer acceptance.

Return task ID/base/head, review status, severity/file:line/evidence, consequence and proposed correction for each finding; include verified checks, remaining evidence and handoff. Clearly distinguish independent review from self-review. Do not fix reviewed code or execute merge.

Версия документа: v1.0

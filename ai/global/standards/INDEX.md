# 1C standards selector

Use this index for implementation and related reviews. It routes to project checks derived from 1C guidance. Confirm the applicable official standard and project version when a rule affects a decision.

1. **Scope.** Classify by behavior, planned edits and dependencies, including embedded queries, event handlers and generated artifacts. Read only the index and the topics needed for the next change. Combine all matching rows.
2. **Implement.** Before working on a topic read its file and check the same relative path under `ai/local/`, including the local index. Apply the [root conflict rules](../../../AGENTS.md#initialization). Reuse unchanged material in context. If a new concern appears, load its topic before proceeding. For an uncovered concern check the project standards and official guidance. Flag missing evidence and pause only decisions that depend on it.
3. **Verify.** Reclassify the actual scoped diff and affected callers. Apply missed topics and recheck affected work. Keep topic paths, relevant local additions, results and gaps in the role's working notes. On resume recheck changed rules. No separate checklist file is required.

| Topic | Project checks | Additional rules by task |
|---|---|---|
| Metadata, objects or extensions | [Metadata](metadata/metadata.md) | [EDT object integrity and UUIDs](metadata/mdo-integrity.md) |
| Access and record restrictions | [Permissions](access/access.md) | Also check [queries](queries/queries.md) when selection depends on visibility |
| BSL modules and handlers | [BSL](code/bsl.md) | [Style and transactions](code/bsl-coding-standards.md), [strict types](code/bsl-strict-types.md), [async calls](code/bsl-async.md) |
| Code review or rework | [BSL](code/bsl.md) | [Review](code/bsl-code-review.md), [anti-patterns](code/bsl-anti-patterns.md), [refactoring](code/bsl-refactoring.md) |
| Queries, report data sets, repeated reads or volume changes | [Correctness and cost](queries/queries.md) | [Optimization](queries/bsl-query-optimization.md) after checking semantics |
| Managed forms and report presentation | [UI](ui/ui.md) | [Taxi 8.3](ui/bsl-form-design-8.3.md), [8.5 differences](ui/bsl-form-design-8.5.md), [layout](ui/form-layout-rules.md), [pictures](ui/common-pictures.md) |
| Form code | [UI](ui/ui.md) and [BSL](code/bsl.md) | [Events and client/server calls](ui/bsl-form-module-rules.md), [reserved names](ui/bsl-form-reserved-names.md) |
| Planning how to test a feature | [Testability](testing/testability.md) | Choose observable criteria and available test levels within the approved scope |

For a role-only change select metadata and access. For a color-only change select UI. For a form handler reading restricted balances combine UI, BSL, queries and access. Select detailed rules only as needed.

Use the [reference index](../references/INDEX.md) for query syntax, functions and БСП. For setup, commands and diagnostic procedures use the [tool index](../tools/INDEX.md).

The five original project checks are metadata, permissions, BSL, query correctness and UI. Additional guides and testability come from the [documented snapshot](../references/INDEX.md#source). Confirm compatibility before applying them. Project instructions govern roles, QA isolation and approval. Examples do not authorize commands, infrastructure changes or a different workflow.

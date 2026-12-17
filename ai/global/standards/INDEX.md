# 1C standards selector

Use this index for implementation and related reviews. It routes to project checks derived from 1C guidance. Confirm the applicable official standard and project version when a rule affects a decision.

1. **Scope.** Classify by behavior, planned edits and dependencies, including embedded queries, event handlers and generated artifacts. Read only the index and the topics needed for the next change. Combine all matching rows.
2. **Implement.** Before working on a topic read its file and check the same relative path under `ai/local/`, including the local index. Apply the [root conflict rules](../../../AGENTS.md#initialization). Reuse unchanged material in context. If a new concern appears, load its topic before proceeding. For an uncovered concern check the project standards and official guidance. Flag missing evidence and pause only decisions that depend on it.
3. **Verify.** Reclassify the actual scoped diff and affected callers. Apply missed topics and recheck affected work. Keep topic paths, relevant local additions, results and gaps in the role's working notes. On resume recheck changed rules. No separate checklist file is required.

| Trigger | Load |
|---|---|
| Configuration objects, attributes, extension, migration, generated sources | [Metadata](metadata.md) |
| BSL module, procedure, handler, transaction or server call | [BSL](bsl.md) |
| Query text, virtual table, data selection, report data set, query inside BSL, loop or changed data volume | [Queries](queries.md) |
| Role, data restriction, privilege or access-sensitive operation | [Access](access.md) |
| Managed form, command, presentation, report layout or interaction | [UI](ui.md) |

Examples: a role change alone uses metadata and access. A color-only edit uses UI. A form handler fetching restricted balances uses UI, BSL, queries and access. Add metadata when it changes object definitions.

# Project records

- Keep project knowledge in `doc/`. Preserve local records when updating the template.
- If requirements live in an external system such as Confluence, reference the original page or ticket and its revision when available. Avoid duplicating the full specification.
- During work, keep the original requirement or its reference in `tasks/<ID>/TASK.md` and approved changes in that task's `DECISIONS.md`. Include the previous and agreed behavior, rationale, approval reference or date, and affected acceptance criteria. Keep open proposals distinct from approved changes.
- If sources conflict or the baseline is inaccessible, identify the unresolved point and ask the owner before implementing the affected behavior. Continue independent work.
- Reflect accepted outcomes in the relevant project documents and keep `doc/index/INDEX.md` current.
- Preserve [task workspaces](workflows/task/README.md) during template updates. At acceptance transfer lasting decisions to `doc/DECISIONS.md` with references to the source and task. Never copy restricted working notes into shared documentation.

## Accepted technical specifications

- After validation, test results and owner acceptance, the Microarchitect reconciles the accepted block specification and contract with the delivered revision, including metadata, access and UI bindings. Resolve discrepancies through the [block handoff](workflows/micro-design.md). Never silently legitimize deviations or publish pending proposals as current behavior.
- Update the existing block document in `doc/`. If none exists, use `doc/technical/<block-id>.md` with a stable project-wide identifier. Merge only accepted changes, preserving other blocks and unaffected behavior. Include current observable contracts or stable project references, technical details, consequential rationale, limitations and traceability to task, approved artifact revisions and delivered version. Keep the document usable without task files. For a purely visual change update affected existing references as needed.
- The initiator updates `doc/index/INDEX.md` and affected architecture links, verifies the document against the accepted scope and records its path and revision in the task plan. Retain task evidence in place. If transfer is blocked, record the gap, responsible role and next check. Keep documentation pending until verified.

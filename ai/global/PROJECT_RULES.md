# Project records

- Keep project knowledge in `doc/`. Preserve local records when updating the template.
- If requirements live in an external system such as Confluence, reference the original page or ticket and its revision when available. Avoid duplicating the full specification.
- During work, keep the original requirement or its reference in `tasks/<ID>/TASK.md` and approved changes in that task's `DECISIONS.md`. Include the previous and agreed behavior, rationale, approval reference or date, and affected acceptance criteria. Keep open proposals distinct from approved changes.
- If sources conflict or the baseline is inaccessible, identify the unresolved point and ask the owner before implementing the affected behavior. Continue independent work.
- Reflect accepted outcomes in the relevant project documents and keep `doc/index/INDEX.md` current.
- Preserve [task workspaces](workflows/task/README.md) during template updates. At acceptance transfer lasting decisions to `doc/DECISIONS.md` with references to the source and task. Never copy restricted working notes into shared documentation.

## Readable deliverables

Before preparing or reviewing a substantive document for human approval or independent reuse, read and apply [owner-docs](skills/owner-docs/SKILL.md) and check its matching local path. Read the file directly if the host has no skill discovery. Apply it within role access only.

Every role writes one current account for both the human reader and the receiving agent. Write owner-facing documents in plain Russian. Use descriptive headings, define abbreviations and identify objects, actors and actions by name before using IDs. Keep exact technical names where necessary. For approval, open with the outcome, what changed, material tradeoffs, open risks and the decision requested. Use tables or diagrams where they clarify relationships.

- State the complete effective rule where it applies, including exceptions, failure and repeat behavior. On revision issue a coherent replacement for the affected deliverable. Keep prior approvals intact. A change list alone is insufficient.
- Keep version IDs and links to decisions, evidence and changes in a separate traceability section within the same access boundary. Describe essential reasoning next to the choice in the appropriate technical document. A reader must never have to follow a decision ID, chat, earlier draft or task log to reconstruct current meaning.
- Reuse stable, accessible project definitions by naming the document, revision, section and dependency. Include the meaning necessary for the recipient here. List any required companion artifacts and supply their exact approved revisions at handoff. No links or summaries that disclose restricted details.
- Before approval and after a material change, read the deliverable as the intended recipient without the history. Check that the reader can explain the result and complete their assigned work using only the permitted package and named project dependencies. Return missing meaning to its author. Traceability and required source checks still apply. Never claim an independent run from a self-check.

## Mechanism knowledge

At acceptance update the existing indexed project description of the mechanism. Keep effective behavior separate from technical reasoning. Record significant constraints, rejected alternatives and why, pilot assumptions, residual risks, measurements with conditions, defect causes and regression checks. For deferred options state what evidence would justify reconsideration. Retain only relevant lessons. Distinguish observed facts from estimates and hypotheses. A previous compromise is open to review when conditions change.

If work stops before acceptance, the initiator preserves reusable evidence in a clearly labelled experimental note within the relevant project document, or an indexed note in `doc/` if none exists. Record scope, revision, evidence, limitations and resumption condition. Do not change accepted behavior or treat trial designs as approved. Apply the same access controls, exclude private notes and record unresolved transfer in the task plan.

If a transfer is incomplete, the initiator leaves a neutral pending notice in the mechanism document or its project index entry, even for a stopped experiment. Identify the mechanism, task ID, responsible contact and next check. Keep evidence in its permitted location. The notice grants no access. If both destinations are unavailable, notify the owner and retain the pending item in the task plan or a safe handoff. Retry publication once access returns and verify the notice from the mechanism entry. Until confirmed, include the neutral warning in reassignment to the next initiator. If the owner is the only reachable recipient, explicitly request that relay in the notification. Clear the notice only after verifying transfer or documenting its resolution.

## Documentation ownership

After owner acceptance the initiator assigns one author for each affected permanent record and tracks product acceptance separately from documentation completion. The Superarchitect updates behavior, policy and architecture. The Designer updates UI documentation and state maps, including visual-only work without a Microarchitect. The Microarchitect reconciles technical specifications where applicable. Developer, Validator and QA supply verified local details within their scope through the initiator, keeping private material private.

The initiator records lasting decisions, checks current behavior, links and index, and records each destination and revision or a reason why no update is needed. Verify that a new session can recover accepted behavior without task files. Keep unresolved transfers open with an owner and next action. Recheck current project records and delivery before resuming delayed work. Escalate overlapping changes instead of overwriting newer decisions.

## Accepted technical specifications

- After validation, test results and owner acceptance, the Microarchitect reconciles the accepted block specification and contract with the delivered revision, including metadata, access and UI bindings. Resolve discrepancies through the [block handoff](workflows/micro-design.md). Never silently legitimize deviations or publish pending proposals as current behavior.
- Update the existing block document in `doc/`. If none exists, use `doc/technical/<block-id>.md` with a stable project-wide identifier. Merge only accepted changes, preserving other blocks and unaffected behavior. Include current observable contracts or stable project references, technical details, consequential rationale, limitations and traceability to task, approved artifact revisions and delivered version. Keep the document usable without task files.
- The initiator updates `doc/index/INDEX.md` and affected architecture links, verifies the document against the accepted scope and records its path and revision in the task plan. Retain task evidence in place unless [revision handling](workflows/task/README.md#retired-revisions) permits relocation. Keep permanent records independent of archive access. If transfer is blocked, record the gap, responsible role and next check. Keep documentation pending until verified.

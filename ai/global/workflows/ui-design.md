# Superarchitect ↔ Designer

Apply the [task protocol](task/README.md) and [owner communication rules](../../../AGENTS.md#owner-communication). Paths below are relative to the task. Use the existing three task documents. Exchange stable artifact references, including when the roles share a session.

## 1. Decide per scenario

The [Superarchitect](../agents/super_architect.md) identifies UI impact during architecture review. The initiator records the route and reason in the relevant `ROADMAP.md` step.

- **Design required** for new or changed screens, form commands, navigation, visible states or feedback, report presentation or processor interaction. Start after the owner approves the relevant architecture or the visual-only baseline below.
- **Skip** when user interaction and presentation remain unchanged. Pass the approved architecture directly to the Microarchitect. Do not create a UI artifact or request empty design approval.
- **Unclear** when the effect on the user cannot be established. Return a specific question to the Superarchitect. Resolve ambiguity before routing the affected scenario. Independent steps can continue.

## 2. Superarchitect → Designer

For a visual-only change to an existing UI, the Superarchitect verifies that actions, navigation, data, rights, state transitions and outcomes stay unchanged. Reference the approved behavior if documented. If architecture is missing, inspect the current form or report at a known project revision. Give the initiator a short brief for the existing `ROADMAP.md` step with the evidence, current behavior, allowed visual changes and acceptance check. Obtain explicit owner confirmation of behavior and scope. Use the step ID, project revision and confirmation reference in place of the architecture revision throughout review, handoff and restart. No separate architecture file is required. If evidence is insufficient, clarify first. If behavior changes, use the full architecture route.

For the full route, add a UI brief to the architecture artifact, e.g. `artifacts/architecture.md`. Link it from the plan. For both routes reuse existing IDs or assign stable scenario IDs. Include:

- Task and step, source revision from `TASK.md`, approved `DECISIONS.md` IDs, architecture or visual-only baseline and owner approval reference.
- Target client and constraints, affected form/report/processor, existing reference or new object, and what must stay unchanged.
- For each scenario: actor and rights, entry state, goal, available data and operations, success and failure outcomes, acceptance criterion. State which presentation choices remain open.

The [Designer](../agents/designer.md) verifies the revision and inputs. Resolve factual gaps from permitted evidence. Return missing decisions before designing dependent elements. Do not infer a permission or invent a data source.

## 3. Designer → Superarchitect

Return the mockup and a compact element map directly in `artifacts/`. One file may contain both. Give each revision a stable reference, e.g. `artifacts/UI-01-v2.md` with a linked preview. Include the input baseline, change summary, open questions and checks still needed.

### Element map

| Scenario / criterion | User role and precondition | Screen and element | Data or command | Initial UI state | Trigger → next state and feedback | Verification or gap |
|---|---|---|---|---|---|---|

Separate rows whenever roles, conditions or outcomes differ. Group identical cases. Specify hidden, visible disabled, read-only or enabled as applicable. For an enabled command distinguish success from refusal on execution, including feedback and the resulting state. For a static element mark the absent action explicitly. Record authorization separately from presentation. Return ambiguous rights to the Superarchitect.

The Superarchitect checks coverage, data availability, permissions, feasibility and agreement with the approved behavior. Return specific mismatches by scenario and element. The Designer owns visual corrections. Architectural review cannot substitute for owner approval. The initiator records the return, responsible role and next check in the same plan step. Recheck changed elements and any scenarios they affect before resubmission.

## 4. Resolve and release

- **Missing data, conflicting rights or changed behavior:** Designer returns the scenario, observed conflict, impact, options and recommendation via the initiator. Superarchitect resolves within approved scope or asks the owner. The initiator records open questions separately from agreed changes in `DECISIONS.md`. Update affected architecture and brief before resuming.
- **Approval:** present the checked preview to the owner through the initiator. Record the exact approved revision, scope, date and approval reference in `ROADMAP.md`. A visual correction alone does not change requirements. Log any agreed requirement change in `DECISIONS.md`.
- **Handoff:** the initiator links the approved architecture or confirmed visual-only baseline, matching owner-approved UI revision, element map and acceptance scenarios for the Microarchitect unless the visual-only release below applies. Mark unverified client checks explicitly. Do not release an affected scenario while a blocking question remains. Follow the [block handoff](micro-design.md) for technical questions and release.
- **Revision or restart:** compare source revision, decision IDs and artifact revisions before resuming. On a change, mark affected approvals and dependent steps for recheck. Retain evidence of earlier approvals. Revalidate and obtain approval for changed designs. If the old and current revisions cannot be distinguished, pause and ask.

The initiator assigns deferred real-client checks to QA with the original client conditions and acceptance criterion. Use the [QA return and retest procedure](testing.md#4-route-and-retest) for both technical and visual-only changes.

## Visual-only release

When the Superarchitect confirms only presentation changes, with unchanged behavior, rights, data, bindings, handlers and logic, skip the Microarchitect. After UI review and owner approval the initiator records the reason and gives Developer and QA separate plan rows with the same source, decisions, confirmed behavior and scope, approved mockup and element map, revisions and acceptance check. These replace both C and M and their approval step, even if neither file exists. Apply the [task protocol](task/README.md) through acceptance. The Designer updates affected UI documentation under [documentation ownership](../PROJECT_RULES.md#documentation-ownership). If technical impact emerges, pause the affected step and return to the Superarchitect for rerouting. Rights changes require C and an access matrix in M even without BSL changes.

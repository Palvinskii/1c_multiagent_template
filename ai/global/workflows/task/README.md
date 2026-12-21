# Task workspace protocol

Apply [task access](../../../../AGENTS.md#task-access) before retrieving context. Use one `tasks/<ID>/` workspace per task. [Create it once](../../../../tasks/README.md) from the supplied template. Resume existing work in place.

## Task continuity

The initiator keeps the same task while pursuing one outstanding acceptance outcome, even across a stage or agent change. Preserve the original request and track agreed revisions. For a separately accepted outcome with its own criteria, such as production rollout after pilot acceptance, create a linked task. Record predecessor, accepted baseline and new criteria in the new task and link back from the prior plan. Clarify ambiguous scope with the owner.

Before design or redesign, recover [mechanism knowledge](../../PROJECT_RULES.md#mechanism-knowledge) via the project index. Check current behavior, relevant failures, evidence, open transfers and conditions for reconsideration against the target revision. Resolve discrepancies before relying on them. Enforce [QA inputs](#qa-inputs) for every retrieval. When stopping an experiment, preserve useful findings under the same knowledge rules.

## Scope and risk

The Superarchitect extracts known constraints for the [task brief](template/TASK.md) and sends them to the initiator for recording. Preserve the original source. Do not require a completed questionnaire. All roles size the work to the agreed outcome. An experiment tests a hypothesis, a pilot needs a usable observable path, production needs evidence for operation, load and recovery. Assess impact independently of stage. Never relax access, confidentiality, integrity, safe retries, isolation or required approvals because work is experimental. Return unresolved material risks through the initiator.

Apply [readable deliverables](../../PROJECT_RULES.md#readable-deliverables) to every handoff, including mockups, review findings and test reports. Return gaps to the author before dependent release.

## Start or resume

The initiator checks the current shared records below. For each role issue only verified, permitted input paths and revisions or scoped extracts, including on restart. Recipients follow these steps within that assignment. A folder, a reference or a newer filename never expands it. Return missing, stale or contradictory inputs before dependent work.

For QA, [QA inputs](#qa-inputs) take precedence over general retrieval steps. Start from the initiator's verified QA assignment and safe references only. Do not open an unclassified plan, source or decision file to determine whether it is safe.

1. Read the assigned task's `ROADMAP.md` for the current step, dependencies, project revision, pending changes, blockers and next action. Check `TASK.md` for the original requirement or its versioned reference.
2. Apply only approved changes from `DECISIONS.md`. Identify the effective baseline by source revision and decision IDs. Use the same baseline for implementation and QA. If the source is inaccessible, ambiguous or inconsistent, return the affected question to the initiator.
3. Check permitted artifacts and the actual working state against the last recorded result. Recheck uncertain results before continuing. Never repeat a side effect just because its record is incomplete.

If an interrupted knowledge transfer is flagged, ask the initiator for a permitted summary and its status. If the index or mechanism record cannot be checked or a failed transfer has no reachable pointer, ask about prior attempts and pending evidence before repeating a dependent action. An experimental observation does not amend accepted behavior.

## Retired revisions

Remove superseded inputs from assignments immediately. Identify the approved successor or hold dependent work. Keep originals in place until a safe move is authorized. A pending move alone does not block independent work. Never select retired inputs via search or a previous assignment.

Only the initiator, on [explicit human instruction](../../../../AGENTS.md#task-access) covering the move and verification, may archive named superseded shared artifacts in `tasks/<ID>/artifacts/archive/<unique-bundle>/` on demand. Reading alone never authorizes moving or restoring. Exclude active dependencies, private records, shared task records, project documentation, product files and tests. Never enumerate the archive to pick a name. Use a fresh destination that fails on collision.

1. Before moving, map old and new paths by ID and revision, including attachments. Check incoming references in assignments, plans, decisions, deliverables and project indexes, plus outgoing links, images and anchors. Use permitted inventories only. Have custodians check restricted sources within their own scope. Defer if coverage or authority is uncertain.
2. Separate current dependencies from historical citations. Reissue affected current documents against an approved successor with required review, then refresh assignments and reassess dependent results. For editable historical citations retain the exact old ID, revision and section with a closed locator in the plan. Remove live links into the archive. Never redirect historical evidence to a newer revision.
3. Rebase relative references in editable material from its destination. Move sealed documents and assets unchanged as a unit preserving relative layout. If any immutable incoming or outgoing link would break or change target, defer the move. Never rewrite approvals or signed evidence.
4. **Before the first change to files, links or directories**, persist and read back a neutral pending entry in `ROADMAP.md`. This is the exception to saving the plan last. Include the bundle ID and revision, exact source and destination paths for each member, the instruction reference and pending verification status. Use this entry only for shared material. If missing, incomplete or inconsistent, do not start.
5. Stage the change with recoverable originals. Verify exact authorized destinations, preserved content, link targets in both directions, anchors and active packages before completing the move. Keep the entry pending until verification and final disposition of originals are confirmed. Close it last with the link check result and original locations or disposition. On failure preserve the working copy, record confirmed steps and outstanding checks where possible and hold only affected assignments.

After interruption treat every pending entry as unverified, even if a copy may be complete. Report exact planned paths from the active plan without probing the archive. Obtain fresh direct human instructions before checking any destination. Reconcile only named paths before continuing. Never discover by enumeration, blindly recreate a bundle or infer permission to move back from permission to verify. Recovery never reactivates an old revision. Continue unrelated work on verified successors.

## Whole-task coverage

The Superarchitect reconciles all original acceptance criteria with approved changes, including external requirements and cross-block behavior. Preserve stable IDs or assign them with versioned source anchors. Give the initiator the active set and the basis for each addition, change or retirement. Never silently remove or reuse an ID.

Before assigning work, after changes and before acceptance, the initiator compares that set with the union of plan assignments in both directions. Each active ID needs named blocks, exactly one accountable participant for the combined outcome, dependencies and a final verification step. Resolve missing IDs, competing owners, orphan assignments and unsupported exclusions before releasing affected work. Route ambiguous scope to the owner.

For each criterion require applicable validation and evidence on the final target delivery and current expectation revision. For shared criteria require a distinct integrated result. Passing individual blocks cannot cover an omitted interaction. Link evidence in the plan and keep gaps explicit. Record any owner risk decision separately from proven coverage.

Reassess coverage when the target stage, environment or impact of failure changes, even with identical functional IDs. The Superarchitect identifies changed evidence needs, including operational support, load and recovery. The initiator obtains approval for changed scope, records the current stage, criticality, decision and required evidence per criterion in the plan, and flags dependent conclusions and tests for reassessment. Notify Validator and QA within their access limits. Where the change has no relevant impact, retain prior evidence with the reason it still applies. Repeat only affected checks subject to the revision and delivery rules. Missing required proof keeps the affected stage unconfirmed.

## Handoff checks

At each handoff the initiator compares the assignment and current revision with the reported coverage, deviations, incomplete diagnostics and next action. Request missing evidence from its owner. Check terminology against the approved domain meanings. For BSL compare each coverage set with the approved interface inventory and actual changed exports in the assigned revision, using authorized evidence. Reconcile both sets once available. Equal totals alone do not establish coverage. Resolve different counts or scopes by method, using neutral summaries. Never relay the Developer's evidence to the Validator or QA. Do not close an affected step on a reading confirmation or a partial check. Allow preliminary review and independent work. Keep only neutral gaps, owners and next checks in the existing plan.

## Owner code review

The initiator requests owner review of code only for a complete, integrable block. Use the existing plan and validation conclusion. Internal partial reviews, owner code review, QA authorization and final acceptance are separate decisions. Independent work or a deferred question never reduces the agreed scope. Only an explicit owner decision recorded against revised criteria can do so.

1. Reconcile every approved operation, dependency and integration point with the exact source snapshot D and applicable delivery S, including local edits. The consumer must be able to use the agreed result without further implementation. A separately agreed library may qualify through its supported interface without a future UI.
2. Require evidence of [implementation checks](../implementation.md#block-completeness) and the Validator's independent [whole-block conclusion](../validation.md#whole-block-conclusion) for that revision. Withhold review for missing links, incomplete mandatory checks, unverified reachability or unresolved blocking findings. Recheck after changes or withdrawal. Partial clearance and a successful build alone never suffice.
3. Record scope, revision, conclusion reference and readiness or blocker in the existing plan. If ready, show the owner what works, how to exercise it, evidence and outstanding QA or acceptance checks. This grants no permission to deploy. If incomplete, keep work internal and tell the owner the blocker, impact, required decision and next action. Show unfinished code only on explicit request, clearly labelled as a draft with missing scope.

## Returns

Send the initiator the affected ID, baseline, public evidence, impact and next check. Hold dependent work only. The initiator identifies the cause, names one correction owner per finding and records the response and verification. Split independent defects. Preserve role isolation. Resolve policy before presentation.

| Cause | Recipient |
|---|---|
| Implementation, metadata or mandatory standard deviation | Developer |
| Contract, signature, binding, role mapping or technical specification defect | Microarchitect |
| Layout, visual state or feedback within approved behavior | Designer |
| Business behavior, rights policy, data ownership, architecture or integration boundary | Superarchitect, with owner approval for material changes |
| Disputed conformance or unclear cause | Validator investigates before assignment of the correction |
| Runtime verification, test, observation or fixture defect | QA |
| Environment, missing access or unavailable tooling | Initiator arranges prerequisites |
| Unresolved tradeoff or repeated disagreement without new evidence | Initiator presents alternatives and impact to the owner |

## Ownership and independence

During architecture review, apply the [UI handoff](../ui-design.md) to determine which steps need a Designer. Record routing and approval references in the existing plan. Use the [block handoff](../micro-design.md) to prepare separate Developer and QA assignments. Apply the [Developer workflow](../implementation.md) for implementation, correction and delivery. Apply the [testing workflow](../testing.md) for independent expectations, delivery checks and retesting. Apply [validation](../validation.md) to each delivery before QA execution, on changes and before acceptance.

- The initiator maintains the three shared documents. Other roles provide decisions, neutral status and handoffs. Keep open questions distinct from approved changes. A changed requirement triggers a review of affected steps and acceptance criteria.
- Store design documents, mockups, procedure graphs and agreed interfaces directly in `artifacts/`. Location grants no access. List permitted relative paths and revisions per assignment. Keep implementation sources and executable tests in their normal project locations.
- Developer stores working documents only in `artifacts/developer/`. QA stores its working documents only in `artifacts/qa/`. Neither may read the other's documents. Select allowed paths before searches or Git operations. Do not recursively load all artifacts or copy private evidence into shared files.
- QA records scenarios and expected outcomes against the approved baseline before execution, without inspecting current implementation or diffs. Preserve prior expectations when requirements change. Record build, actual outcome and evidence separately in the QA area. Return a failed public scenario, requirement and observed mismatch through the initiator without disclosing private documents. Only test preparation runs alongside development. Execution and retests require positive validation of the affected delivery.

## Test access

- Developer may read and run previously accepted executable tests within scope. Keep new or modified QA tests isolated at whole-file granularity. The initiator may release a specific file revision only after QA confirms every check in it has completed independent verification. One pending, blocked or unexecuted check keeps the entire revision closed, including excerpts and diagnostic output. Record the release in the plan. Reapply isolation to new revisions. Private plans, notes, reports and logs remain restricted.
- Select permitted paths and revisions before retrieval. Limit searches, diagnostics, builds and CI output at source. A shared folder, test extension or existing file name does not authorize access to unreleased edits.
- If mixed results cannot be separated before exposure, skip the broad command. Ask the initiator to arrange an isolated check or route it to QA after validation. Return neutral findings only. Apply root clean-context recovery on accidental exposure.

## QA inputs

- Keep TASK.md, DECISIONS.md and neutral plan entries focused on behavior and approved scope. Put implementation rationale in M or the technical architecture and link it without reproducing details. Before QA retrieval the initiator verifies each allowed input, including external pages and open questions. If a source is mixed, supply a verified behavior-only extract with source revision, decision and criterion IDs. Keep the original authoritative. Reissue on change. If no safe version exists, pause affected preparation and request it through the initiator.

- On start or resume use only the verified QA row and permitted baseline. Until expectations are fixed, withhold the full plan, architecture, technical reviews and M. Supply necessary behavior through verified extracts. The initiator lists the approved requirements and changes, acceptance criteria, behavior and UI references, and public contract C when applicable. Keep algorithm details out of the plan. Link M only in the Developer assignment during parallel preparation. Include the neutral [mandatory questions](../testing.md#validator-questions) and their current disposition.
- Until QA records expectations in its private area for this baseline, allow QA to resume its own private records for this baseline. Exclude M, graphs, implementation details and mixed documents. If a project document combines contract and implementation, supply a separate public contract or a verified extract containing only approved guarantees. A heading link that loads the whole document is insufficient. If missing, request the public input and pause affected cases.
- Once expectations are saved, QA may consult relevant technical specifications for diagnosis. Preserve the original expectations. Never infer a changed requirement from implementation. On a revised baseline apply the same rule to affected cases, starting in a clean context if technical details were already loaded. Developer working materials remain off limits.

## Save and transfer

- Except for the [pre-move entry](#retired-revisions), at each decision, completed step, blocker or pause, save artifacts first. Record agreed changes and update `ROADMAP.md` last. Keep a separate row for each parallel assignment. Include the verified result, relevant baseline, unresolved issues, responsible role and next check. Keep private progress details in the corresponding isolated directory.
- Preserve significant questions and rationale without chat transcripts. If a write fails, report what remains unsaved. A handoff requires accessible project files, pending changes and permitted task records. A commit ID alone cannot restore uncommitted work.
- After reconciling [current clearance and attempt evidence](../validation.md#changes-and-withdrawal), test results and owner acceptance, reconcile lasting results with [project records](../../PROJECT_RULES.md). Complete the [technical specification transfer](../../PROJECT_RULES.md#accepted-technical-specifications). Link the updated documents and note any remaining follow-up in `ROADMAP.md`. Never delete the workspace, commit or push automatically.

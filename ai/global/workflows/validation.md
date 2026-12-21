# Validation and QA authorization

Follow the [task protocol](task/README.md). The initiator maintains the plan. The [Validator](../agents/validator.md) owns independent conclusions. QA prepares in parallel with development and executes only after clearance.

## Bind the inputs

- Assign the scope, criterion IDs, source requirement revision, approved decision IDs, architecture, matching C and M, applicable UI revision or skip reason, base revision and permitted source paths. For [visual-only work](ui-design.md#visual-only-release) use the confirmed package without C or M. For rights changes include the access matrix. Verify linked previews and other dependencies. An ambiguous revision blocks its scope.
- Developer identifies the exact product inputs handed to the build. The initiator records a reproducible source identity D and a reference to retained inputs. Use an immutable build snapshot or a digest of a sorted manifest of relative paths and content hashes for the complete approved build inputs, including extensions, metadata, role files, local additions, modifications and deletions relative to the base. Include build settings affecting output. A branch, HEAD or path list alone cannot identify local edits. Keep private records outside product inputs.
- The initiator links D to the specific delivery S through build evidence. The Validator checks the reviewed snapshot against D and the D-to-S link before clearance. Review can start before a build exists. Missing evidence permits preliminary findings only. QA verifies the installed S separately through the [delivery check](testing.md#2-match-the-delivery).

Check the current stage and impact against [coverage](task/README.md#whole-task-coverage) at intake and on revision. Reassess affected clearance even on unchanged sources. Separate missing review evidence from tests still due under a valid clearance. Never equate permission to test with production readiness.

## Whole-block conclusion

For [owner code review](task/README.md#owner-code-review) state separately in the existing conclusion whether the complete approved block is implemented and integrable on the reviewed revision. Independently trace every required normal path and refusal through actual bindings and dependencies. Reconcile new elements back to consumers using the [completeness criteria](implementation.md#block-completeness) and authorized sources, without opening private work records. Check indirect dispatch and reachable conditions. Flag missing functionality, unused additions and unsupported integration claims. State the missing scope or evidence on any partial review.

A known deviation requires return, an unverified required link remains blocked. Distinguish checks reserved for QA from missing implementation. The whole-block conclusion does not change the individual QA clearance rules below.

## Issue a conclusion

Save a new stable ID V per review in `artifacts/V-<id>.md` or an equivalent immutable project reference. Include reviewer, date, scope, approved input revisions, D, S, build evidence, checks performed, gaps, findings and prior V when applicable. Record each criterion once:

| Criterion / operation | Required behavior and basis | Source location and evidence | Verdict and reason | Return owner or QA check |
|---|---|---|---|---|

- **CLEARED** permits QA for the specified scope only. Mandatory review checks have evidence and no blocking mismatch remains. Record runtime questions for QA. Optional improvements do not block.
- **RETURN** requires a correction or an approved change. State the counterexample and a verifiable resolution condition.
- **BLOCKED** means a required input, approval or review check is missing or ambiguous. Identify the evidence needed. Never infer clearance from silence or an empty review.

Only explicitly cleared independent criteria may proceed. Hold dependent criteria when a shared prerequisite fails. The initiator records V, D, S, scope, status and next action in the plan. Keep technical detail in the conclusion. Record prerequisite IDs and justify independent clearance in the plan. A dependent criterion remains on hold until its prerequisites are cleared. Give QA only the neutral clearance reference, scope, delivery information and public questions allowed by [QA inputs](task/README.md#qa-inputs).

### Findings and QA questions

- Within each criterion row reference distinct findings by stable IDs such as V1/F1 and V1/F2. For each record severity, blocking status, evidence, responsible role and resolution condition. In subsequent conclusions link each original ID to the response, recheck evidence and outcome. One unresolved blocking defect keeps the criterion at RETURN. A general assertion that the criterion was fixed is insufficient.
- Separately identify mandatory runtime questions within approved scope, e.g. V1/Q1. Give the initiator a neutral ID, criterion, observable condition and approved basis. The initiator lists each in the plan and QA assignment without technical reasoning, test instructions or private evidence. A question may require a run under CLEARED. It prevents a final pass until [QA reconciles coverage](testing.md#validator-questions). Route proposed new requirements for owner approval before making them mandatory.

## Resolve and repeat

Route through the initiator. Preserve original findings and link responses by ID.

Use [common routing](task/README.md#returns). For disputed conformance compare the public reproduction with the approved design and source snapshot. Never dismiss a runtime failure from inspection alone. Recheck each original finding against the corrected scope.

## Changes and withdrawal

A QA failure triggers investigation. It does not automatically withdraw all clearance. If new evidence changes the Validator's assessment even on the same D and S, the Validator immediately identifies the affected criteria and issues a superseding decision. The initiator immediately suspends the overlapping scope and dependent criteria, records the effective time, evidence reference, old and new V, dependencies and affected attempts, and notifies QA and the responsible roles. If a replacement is pending, the suspension still applies. QA safely stops affected cases and retains interrupted evidence outside valid coverage. Keep the prior V effective for demonstrably independent criteria. Restore this scope history from the plan on resume.

1. On any change to requirements, design, source content or delivery, whoever discovers it informs the initiator. Suspend affected clearance immediately. Record the event, time, reason, V, scope and affected attempts in the plan. Notify QA and the responsible roles. If impact is uncertain, hold the whole dependent block.
2. Validator traces changed inputs and consumers. QA independently identifies affected cases. Record the rationale for retaining unaffected results. A new D or S requires a new conclusion covering the current pair. Reference earlier evidence only for demonstrably unchanged checks. QA reruns affected cases and never counts a result from another S as a pass on this delivery.
3. Each QA attempt retains the exact V and scope in force at start. A withdrawal stops affected execution safely. Preserve interrupted evidence and exclude revoked coverage. A subsequent V cannot authorize an earlier attempt retroactively, even for the same S. Retest affected cases under the new V.
4. At restart, before QA reports and before owner acceptance, the initiator reconciles the current approved inputs, D, S, effective V per criterion and QA evidence. Check withdrawal history, including changes since the last attempt. If identity, status or coverage is uncertain, record the gap and withhold readiness for that scope. Keep owner acceptance separate. Apply [whole-task coverage](task/README.md#whole-task-coverage) before declaring the task ready.

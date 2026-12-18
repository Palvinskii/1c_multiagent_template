# Independent testing and return

Use the [task protocol](task/README.md) and [root access rules](../../../AGENTS.md#task-access). The initiator maintains shared records. [QA](../agents/qa.md) maintains private expectations and run evidence. Test preparation runs alongside development. Execution follows validation.

## 1. Prepare in parallel

Read the QA assignment and explicitly permitted baseline. For technical work require public contract C. For a [visual-only release](ui-design.md#visual-only-release), use confirmed behavior, scope, approved mockup, map and criteria directly. Respect [QA inputs](task/README.md#qa-inputs) on every restart. Exclude mixed technical documents. If exposed prematurely, tell the initiator without reproducing details and restart affected preparation in a clean context.

Before execution save a versioned expectation set, e.g. `artifacts/qa/expectations-v1.md`. Include source revision, approved decision IDs, C or visual references, target environment and the following fields per case:

| Case / criterion / operation | Risk and level | Actor, data and preconditions | Action | Expected result, persisted effects and forbidden effects | Basis |
|---|---|---|---|---|---|

Use stable IDs. State how to observe each result. For gaps return a precise question and suspend only the affected cases. Save the expectation revision before running or diagnosing. Tell the initiator only its neutral ID and readiness. On restart QA may reopen its own saved records. Preserve older expectations. Re-derive affected expectations from approved changes in a fresh context when necessary. A new build alone never changes them.

Choose relevant checks:
- Rights: allowed, denied, combined roles, direct operation versus UI, record visibility and absence of forbidden writes. Use separate sessions. For rights-only changes derive outcomes from C without opening M.
- Queries and reports: known input with independently calculated keys, row counts and totals. Include missing values, duplicates, period boundaries, filters and user visibility as applicable. Never compute expected results with the operation under test.
- State changes: inspect persisted state after success, refusal, interruption or retry. Use controlled substitutes for external effects. Check concurrency only on a suitable isolated target.
- UI: cover approved states, errors and recovery in the required clients and sizes. Include deferred checks from the Designer. Source inspection cannot close a real-client check.

## 2. Match the delivery

Before any run or rerun the initiator records the positive Validator result for the affected scope and delivery. QA checks that reference and [test isolation](../COMMON.md#test-isolation). Missing, stale or negative validation blocks dependent execution. Continue independent preparation. If validation is withdrawn during a run, stop affected checks safely, preserve evidence as pending and request renewed validation before retesting.

The initiator maps the approved C and M revisions or visual package to a unique delivery ID in the plan, using build and deployment evidence. Keep M references in the Developer row. Give QA the public baseline, intended ID, target and a permitted way to verify the installed delivery. Distinguish changed extensions, rights and uncommitted inputs. A matching signature, branch or commit alone is insufficient.

QA independently compares the intended ID to the actual target using a trusted deployment record tied to that target or an installed build marker with equivalent coverage. Record evidence and relevant configuration, active extensions, platform, client, actor and data state. If stale, ambiguous or unverifiable, block dependent execution and request a verifiable target. Preserve preparation. Recheck after redeployment or restart. If the target changes during a run, isolate uncertain results and rerun them.

For technical blocks verify public entry points against C before dependent tests. For visual-only work verify the approved UI package and delivery without requiring C or M. Return a mismatch by operation ID. Follow the [block revision rules](micro-design.md) for a changed contract.

## 3. Execute and retain evidence

Use dedicated synthetic data, independent sessions and reproducible setup. Serialize tests sharing mutable resources. Confirm cleanup boundaries before writing. Restore only test-owned state and report incomplete cleanup. Never repeat an uncertain external side effect on resume.

Keep a separate run record per attempt in `artifacts/qa/`, e.g. `run-<id>.md`, or reference equivalent durable runner output. Link expectation revision, test version, delivery evidence, environment, case IDs, actual outcomes and sanitized diagnostics. Use PASS only for verified expectations, FAIL for observed contradictions on a valid run, BLOCKED for missing prerequisites or invalid execution, NOT RUN for pending cases. Record reasons. Investigate inconsistent results and retain all attempts. A successful retry alone cannot establish stability.

## 4. Route and retest

Send only a neutral finding through the initiator: criterion, operation or element, delivery, public preconditions and action, expected guarantee, actual mismatch, impact and reproducibility. Exclude private cases, logs, test code and internal paths. The initiator assigns a responsible role and next check.

| Finding | Responsible action |
|---|---|
| Delivered behavior differs from the approved contract or UI | Developer corrects the implementation. |
| Approved layout or feedback itself fails in the client | Designer revises the design through UI review. |
| Missing interface guarantee, incompatible binding or technical specification | Microarchitect reconciles the contract or specification. |
| Ambiguous behavior, rights policy or architecture constraint | Superarchitect resolves within scope or seeks an owner decision. |
| Cause disputed or design conformance uncertain | Validator compares implementation and approved design, then returns findings via the initiator. QA retains the observed result. |
| Test or fixture error | QA repairs the test, preserves the earlier record and reruns. Explain any correction to a misread criterion from approved evidence. |
| Target, data or runner unavailable | Initiator arranges prerequisites. QA provides runnable tests or manual steps and leaves the check open. |

QA repeats the failing scenario and affected regressions on the confirmed delivery, including the original client conditions. Only a verified repeat closes a failed client check. For a deferred first run require direct evidence from the target client. If an owner runs manual steps, label the executor and verify supplied evidence. The initiator records closure or remaining gaps in the plan. Report per-criterion results, delivery, untested scope and residual risk to the owner via the initiator. Acceptance of a known risk never converts a missing or failed test into a pass.

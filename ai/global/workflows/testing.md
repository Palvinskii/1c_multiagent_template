# Independent testing and return

Use the [task protocol](task/README.md) and [root access rules](../../../AGENTS.md#task-access). The initiator maintains shared records. [QA](../agents/qa.md) maintains private expectations and run evidence. Test preparation runs alongside development. Execution follows validation.

## 1. Prepare in parallel

Read the QA assignment and explicitly permitted baseline. For technical work require public contract C. For a [visual-only release](ui-design.md#visual-only-release), use confirmed behavior, scope, approved mockup, map and criteria directly. Respect [QA inputs](task/README.md#qa-inputs) on every restart. Exclude mixed technical documents. If exposed prematurely, tell the initiator without reproducing details and restart affected preparation in a clean context.

Before execution save a versioned expectation set, e.g. `artifacts/qa/expectations-v1.md`. Include source revision, approved decision IDs, C or visual references, target environment and the following fields per case:

| Case / criterion / operation | Risk and level | Actor, data and preconditions | Action | Expected result, persisted effects and forbidden effects | Basis |
|---|---|---|---|---|---|

Assign stable case IDs and list the mandatory set for each criterion before execution. Distinguish optional exploration. Map runner identifiers or manual steps to those IDs. State how to observe each result. For gaps return a precise question and suspend only the affected cases. Save the expectation revision before running or diagnosing. Tell the initiator only its neutral ID and readiness. On restart QA may reopen its own saved records. Preserve older expectations. Re-derive affected expectations from approved changes in a fresh context when necessary. A new build alone never changes them.

Choose relevant checks:
- Rights: allowed, denied, combined roles, direct operation versus UI, record visibility and absence of forbidden writes. Use separate sessions. For rights-only changes derive outcomes from C without opening M. Exercise the denied operation explicitly. A runner skipping it because of missing rights provides no evidence of refusal.
- Forbidden effects: confirm the actor's actual roles and data scope. Separate the actor from the observation method. Establish that the authorized observer can detect the prohibited change under the test conditions. Never elevate the actor. Check persisted state before test cleanup or rollback can mask a change. If the guarantee concerns an attempted write, require evidence of the attempt or its absence. An error message or invisibility alone cannot establish either. Mark an unobservable guarantee BLOCKED even if the refusal itself was verified.
- Queries and reports: known input with independently calculated keys, row counts and totals. Include missing values, duplicates, period boundaries, filters and user visibility as applicable. Never compute expected results with the operation under test.
- State changes: inspect persisted state after success, refusal, interruption or retry. Use controlled substitutes for external effects. Check concurrency only on a suitable isolated target.
- UI: cover approved states, errors and recovery in the required clients and sizes. Include deferred checks from the Designer. Source inspection cannot close a real-client check.

## 2. Match the delivery

Before any run or rerun the initiator records the positive Validator result for the affected scope and delivery. QA checks that reference and [test isolation](../COMMON.md#test-isolation). Missing, stale or negative validation blocks dependent execution. Continue independent preparation. If validation is withdrawn during a run, stop affected checks safely, preserve evidence as pending and request renewed validation before retesting. Follow [withdrawal rules](validation.md#changes-and-withdrawal). Record the original clearance ID, scope, delivery and start time with each attempt. On withdrawal record time, reason, affected cases and interruption. Never reassign an earlier attempt to a later verdict.

The initiator maps the approved C and M revisions or visual package to a unique delivery ID in the plan, using build and deployment evidence. Keep M references in the Developer row. Give QA the public baseline, intended ID, target and a permitted way to verify the installed delivery. Distinguish changed extensions, rights and uncommitted inputs. A matching signature, branch or commit alone is insufficient.

QA independently compares the intended ID to the actual target using a trusted deployment record tied to that target or an installed build marker with equivalent coverage. Record evidence and relevant configuration, active extensions, platform, client, actor and data state. If stale, ambiguous or unverifiable, block dependent execution and request a verifiable target. Preserve preparation. Recheck after redeployment or restart. If the target changes during a run, isolate uncertain results and rerun them.

For technical blocks verify public entry points against C before dependent tests. For visual-only work verify the approved UI package and delivery without requiring C or M. Return a mismatch by operation ID. Follow the [block revision rules](micro-design.md) for a changed contract.

## 3. Execute and retain evidence

Use dedicated synthetic data, independent sessions and reproducible setup. Serialize tests sharing mutable resources. Confirm cleanup boundaries before writing. Restore only test-owned state and report incomplete cleanup. Never repeat an uncertain external side effect on resume.

Keep a separate run record per attempt in `artifacts/qa/`, e.g. `run-<id>.md`, or reference equivalent durable runner output. Link expectation revision, test version, delivery evidence, environment, case IDs, actual outcomes and sanitized diagnostics. Use PASS only for verified expectations, FAIL for observed contradictions on a valid run, BLOCKED for missing prerequisites or invalid execution, NOT RUN for pending cases. Record reasons. Investigate inconsistent results and retain all attempts. A successful retry alone cannot establish stability.

### Validator questions

At handoff, on resume and before reporting, reconcile every mandatory public question from the plan against the applicable clearance and criterion. Never open the technical conclusion to recover a missing question. Ask the initiator for the neutral entry. QA chooses how to test.

- Map the question privately to existing case IDs, add a case in a new expectation revision preserving earlier expectations, or record a blocker and next action. For a late question derive any new expectation from approved inputs under the same independence rules. Reuse existing results only if the recorded evidence actually answers the question and the baseline is still valid.
- Return only the question ID, coverage status, outcome or gap and next action to the initiator. Mapping alone does not prove success. Missing, unanswered or blocked mandatory questions prevent criterion PASS. Refer scope expansion for approval.
- When clearance changes on the same delivery, check the effective time and dependencies. Stop affected cases, preserve attempt history and exclude withdrawn results. Continue unaffected cases only under confirmed independent clearance.

### Reconcile coverage

Before reporting and on resume, reconfirm the effective clearance and scope with the initiator. Exclude results outside the original clearance and withdrawn coverage. Compare mandatory IDs per criterion with actual case results from applicable attempts for the same expectation revision and verified delivery. Count each required ID once. Resolve conflicting attempts explicitly. Keep prior failures and flag unstable outcomes. An empty report, duplicates, skipped cases or results from another baseline cannot fill gaps.

Record each missing case as NOT RUN or BLOCKED with reason, responsible role and next action. Report FAIL for confirmed unresolved contradictions and retain any coverage gaps alongside it. Report criterion PASS only for a nonempty required set with a verified pass for every required case and no unresolved contradictions. Otherwise report incomplete coverage unless a failure already determines the result. Send only neutral criterion status, coverage, blockers and next steps to the plan.

### Correct tests and expectations

- If a test checks the wrong field but the expected outcome is correct, revise the test or fixture version only. Keep the expectation revision.
- If an expectation misreads an unambiguous approved requirement, create a new expectation revision even when C is unchanged. Record the previous ID, difference, exact approved basis, reason and affected cases. Preserve prior attempts under their original revisions. Rerun against the corrected expectations. Never infer a correction from observed behavior alone.
- If multiple readings remain possible, return the question via the initiator to the contract or requirement owner. Keep the affected expectation pending until clarified.

## 4. Route and retest

Send only a neutral finding through the initiator: criterion, operation or element, delivery, public preconditions and action, expected guarantee, actual mismatch, impact and reproducibility. Exclude private cases, logs, test code and internal paths. The initiator assigns a responsible role and next check.

| Finding | Responsible action |
|---|---|
| Delivered behavior differs from the approved contract or UI | Developer corrects the implementation. |
| Approved layout or feedback itself fails in the client | Designer revises the design through UI review. |
| Missing interface guarantee, incompatible binding or technical specification | Microarchitect reconciles the contract or specification. |
| Ambiguous behavior, rights policy or architecture constraint | Superarchitect resolves within scope or seeks an owner decision. |
| Cause disputed or design conformance uncertain | Validator compares implementation and approved design, then returns findings via the initiator. QA retains the observed result. |
| Test or expectation error | QA follows [revision rules](#correct-tests-and-expectations), preserves the prior attempt and reruns after resolution. |
| Target, data or runner unavailable | Initiator arranges prerequisites. QA provides runnable tests or manual steps and leaves the check open. |

QA repeats the failing scenario and affected regressions on the confirmed delivery, including the original client conditions. Only a verified repeat closes a failed client check. For a deferred first run require direct evidence from the target client. If an owner runs manual steps, label the executor and verify supplied evidence. The initiator records closure or remaining gaps in the plan. Report per-criterion results, delivery, untested scope and residual risk to the owner via the initiator. Acceptance of a known risk never converts a missing or failed test into a pass.

# Detailed design and parallel handoff

Apply the [task protocol](task/README.md) and [owner communication](../../../AGENTS.md#owner-communication). All paths below are task-relative. The initiator maintains the plan and decisions. The [Microarchitect](../agents/micro_architect.md) maintains the two design artifacts.

## Inputs and returns

For one plan step verify the project revision, TASK.md source revision, applicable approved DECISIONS.md IDs, criteria and dependencies. Follow the [UI route](ui-design.md). Require approved architecture or the confirmed visual-only baseline, plus the matching approved mockup and map or a documented skip. For a [visual-only release](ui-design.md#visual-only-release), follow that route instead of this workflow. All pair requirements below apply only to technical blocks.

Route gaps through the initiator with scenario, conflicting references, impact, options and recommendation. Pause only dependent work.

Use [common routing](task/README.md#returns). Obtain owner approval for material changes, record requirement changes via the initiator and reapply UI review to changed designs.

- Resolve metadata, role mapping, binding, signature, graph or algorithm defects within scope as Microarchitect. When a correction affects a shared interface, identify all callers and dependent blocks.

## Artifacts per block

Use stable block, operation and revision IDs. Record input references, unresolved checks and changes since the prior revision. Apply [readable deliverables](../PROJECT_RULES.md#readable-deliverables). Keep traceability separate from the current description. Use meaningful names alongside codes. State effective definitions and list any versioned project dependencies.

**Shared contract**, e.g. `artifacts/C-01-v1.md`. For each operation give criterion, actor, entry event or callable module and signature, typed inputs and outputs, optional values, preconditions, permissions, observable success, refusal, error and side effects. Include UI state references, repeat or concurrent behavior and measurable limits when required. Identify a supported test boundary. Keep algorithms, test scripts and private observations out. Never invent missing business outcomes.

**Technical specification**, e.g. `artifacts/M-01-v1.md`. Reference the exact contract. Apply the [block specification](../agents/micro_architect.md#technical-specification-by-block). Include dependency order and any applicable graph, internal signatures and critical algorithm steps. Link each non-obvious decision to its objects or nodes and criterion. Record the constraint and evidence, viable alternative, chosen approach, why it wins, cost or risk, verification and condition for reconsideration. Omit routine explanations. Put any externally required guarantee in the contract so QA need not infer it from the design.

## Release and resume

Before requesting approval, check readiness from each recipient's permitted inputs. For each independently testable operation, trace criterion → contract ID → callable signature, data operation or UI event → observable outcome. Verify that the technical specification references that ID and that object constraints, access matrix, bindings and call sites agree. Link existing definitions instead of copying them. If the outcome or invocation can only be inferred from the specification, correct the contract first. QA chooses its own cases.

Check independent transfer before presenting the pair. Hide the decision log, previous drafts and chat for this content check only. The public contract must let a new tester derive expected outcomes without internal design. The contract and specification together must let a new implementer build the block without reconstructing earlier choices. The metadata inventory within the specification must identify each object, its properties, dependencies and creation order without historical lookups. Include applicable approved UI materials and named stable project dependencies. If a reader needs a missing fact, revise the responsible artifact and recheck consistency before approval. Keep actual QA isolated.

For the pilot, use the approval rule below pending an owner decision on which blocks need separate approval.

1. The Microarchitect returns both references, coverage, open issues and material choices. The initiator obtains explicit owner approval of the pair for this block, recording references, scope, date and evidence in ROADMAP.md. An existing approval must cover these revisions. Do not release blocked scenarios.
2. Create two parallel plan rows with the same approved source, decisions, architecture or visual baseline, applicable UI, criteria and contract revision. Give each recipient the assigned scope, permitted paths, expected result and next check. Use separate clean contexts per [task access](../../../AGENTS.md#task-access).
   - Developer also receives the matching technical specification. Follow the [implementation workflow](implementation.md) for checks, returns and delivery evidence.
   - QA derives and records independent unit and scenario expectations from shared requirements and interfaces before inspecting execution. Apply [QA inputs](task/README.md#qa-inputs) before and after recording expectations. If a test needs a missing public guarantee, return the gap. Run only after positive validation of the matching delivery and report results separately. Follow the [testing workflow](testing.md) for delivery identity, returns and retesting.
   - Once expectations are recorded and validation passes, QA checks the build's public entry points against the assigned contract before running dependent tests. QA reports a signature mismatch by operation ID through the initiator and preserves its expectations. The Developer corrects implementation drift. For a contract defect the Microarchitect follows the revision process below.
3. Each recipient checks versions and scope before starting or resuming. Return ambiguities to the Microarchitect via the initiator by operation ID and public evidence. Never relay private notes or tests to the other recipient. Correct implementation-only deviations with the Developer.
4. On a changed contract, mark both dependent rows for review, retain earlier expectations, obtain approval and reissue matching revisions. For an internal-only revision verify that the contract still holds, update design approval and Developer assignment, preserve QA expectations and flag affected checks for rerun on the new build. Resume unaffected work independently.

After acceptance follow [specification transfer](../PROJECT_RULES.md#accepted-technical-specifications), including for changes without code.

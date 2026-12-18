# Developer handoff

Apply the [task protocol](task/README.md) and [owner communication](../../../AGENTS.md#owner-communication). The initiator maintains the plan. The [Developer](../agents/developer.md) owns the implementation and private checks.

## Start or resume

1. Read the Developer row, task source revision, approved decisions, scope, criteria, project revision and permitted paths. Check current sources and pending edits before writing. Separate existing changes and avoid overwriting them. If paths are unclear, ask the initiator before searching.
2. Verify the [block handoff](micro-design.md) including matching approved architecture, C, M and applicable UI or skip reason. For a [visual-only release](ui-design.md#visual-only-release), use its approved package directly. If an edit needs logic, permissions or binding changes, stop that edit and return it for rerouting. A rights-only change requires C and M.
3. Map operations to affected objects, callers and observable outcomes. Use the [standards selector](../standards/INDEX.md) before editing, during implementation and on the final diff. Record pre-existing diagnostics where available. On a changed baseline recheck dependent work before reusing it.

## Questions and defects

Route through the initiator. Cite step, operation or element, baseline, observed conflict, impact, options, recommendation and the needed decision. Continue independent work.

| Issue | Action |
|---|---|
| Implementation differs from approved behavior | Developer reproduces, corrects and reruns affected checks. |
| C and M disagree, signature is infeasible, object properties or bindings are missing | Microarchitect resolves details and identifies affected callers. |
| Business meaning, data ownership, permission policy or module boundaries must change | Superarchitect reviews with the owner. Obtain revised approvals before proceeding. |
| Layout or visual state is unclear | Designer clarifies by element ID. Route conflicts involving rights or behavior to the Superarchitect first. |
| Validator reports a mismatch | Compare cited source and criterion, correct implementation or return conflicting evidence. Request revalidation on the new revision. |
| QA reports a failure | Use only the public scenario, expected guarantee, observed mismatch and delivery ID relayed by the initiator. Reproduce independently. Request validation of the correction before QA repeats the check. Never request private QA records. |

## Delivery

- Before self-checks and reruns apply [test access](task/README.md#test-access) and [environment isolation](../COMMON.md#test-isolation).
- For each distinct outcome record criterion or operation ID, check method (source inspection, diagnostic or runtime), outcome, evidence, blocker and exact resumption condition in the Developer area. Group IDs only if evidence and next action match. Source inspection leaves required runtime verification pending. On resume identify each outstanding check separately.
- Review the scoped diff against each criterion and the approved design. Check affected callers and adjacent behavior. Run available diagnostics, build and permitted focused checks on an isolated target. Separate existing failures from new ones. A skipped or blocked check is never a pass. Keep detailed commands, evidence and unfinished work in the Developer area for restart.
- Return a short status to the initiator with task and step, approved references, changed objects, source revision and pending edits, actual build or delivery identifier if available, neutral per-criterion statuses, methods and blockers, risks, missing evidence and next action. Identify unbuilt changes explicitly. A source revision alone does not prove what is installed. Identify the exact product inputs including uncommitted contents under the [validation workflow](validation.md#bind-the-inputs). Notify the initiator of every subsequent change before reusing a verdict.
- The initiator links the implementation and approved design for the Validator and passes only QA-permitted inputs and the intended delivery reference to QA. Keep private paths and algorithm details out of QA inputs. If the target cannot be identified, flag the dependent run as pending. Report corrected delivery and impacted criteria for repeat checks. Validation, independent testing and owner acceptance remain separate. Use the [delivery check](testing.md#2-match-the-delivery) before a QA run. Require positive validation before QA execution or retest.

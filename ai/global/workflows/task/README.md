# Task workspace protocol

Apply [task access](../../../../AGENTS.md#task-access) before retrieving context. Use one `tasks/<ID>/` workspace per task. [Create it once](../../../../tasks/README.md) from the supplied template. Resume existing work in place.

## Start or resume

1. Read the assigned task's `ROADMAP.md` for the current step, dependencies, project revision, pending changes, blockers and next action. Check `TASK.md` for the original requirement or its versioned reference.
2. Apply only approved changes from `DECISIONS.md`. Identify the effective baseline by source revision and decision IDs. Use the same baseline for implementation and QA. If the source is inaccessible, ambiguous or inconsistent, return the affected question to the initiator.
3. Check permitted artifacts and the actual working state against the last recorded result. Recheck uncertain results before continuing. Never repeat a side effect just because its record is incomplete.

## Ownership and independence

During architecture review, apply the [UI handoff](../ui-design.md) to determine which steps need a Designer. Record routing and approval references in the existing plan.

- The initiator maintains the three shared documents. Other roles provide decisions, neutral status and handoffs. Keep open questions distinct from approved changes. A changed requirement triggers a review of affected steps and acceptance criteria.
- Store shared design documents, mockups, procedure graphs and agreed interfaces directly in `artifacts/`. Reference them by relative path from the plan. Keep implementation sources and executable tests in their normal project locations.
- Developer stores working documents only in `artifacts/developer/`. QA stores its working documents only in `artifacts/qa/`. Neither may read the other's documents. Select allowed paths before searches or Git operations. Do not recursively load all artifacts or copy private evidence into shared files.
- QA records scenarios and expected outcomes against the approved baseline before execution, without inspecting current implementation or diffs. Preserve prior expectations when requirements change. Record build, actual outcome and evidence separately in the QA area. Return a failed public scenario, requirement and observed mismatch through the initiator without disclosing private documents.

## Save and transfer

- At each decision, completed step, blocker or pause, save artifacts first. Record agreed changes and update `ROADMAP.md` last. Keep a separate row for each parallel assignment. Include the verified result, relevant baseline, unresolved issues, responsible role and next check. Keep private progress details in the corresponding isolated directory.
- Preserve significant questions and rationale without chat transcripts. If a write fails, report what remains unsaved. A handoff requires accessible project files, pending changes and permitted task records. A commit ID alone cannot restore uncommitted work.
- After validation, test results and owner acceptance, reconcile lasting results with [project records](../../PROJECT_RULES.md). Link the updated documents and note any remaining follow-up in `ROADMAP.md`. Never delete the workspace, commit or push automatically.

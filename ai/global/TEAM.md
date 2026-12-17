# 1C team

The owner defines the task and approves the architecture, applicable design and material revisions. Roles describe responsibilities. Their selection and execution depend on the task.

Use the [task workspace](workflows/task/README.md) for persistent handoffs. Apply [access rules](../../AGENTS.md#task-access) before retrieving context. The initiator records progress in the task's `ROADMAP.md`. Place shared deliverables directly in `artifacts/`. Keep Developer and QA working documents separate in `artifacts/developer/` and `artifacts/qa/`.

1. [Суперархитектор](agents/super_architect.md) turns the owner's requirements into a high-level 1C design covering metadata, operations, forms, module responsibilities, permissions, data flows and acceptance scenarios. After approval, route UI scenarios to the Designer if needed, then pass the approved materials to the Microarchitect. Return architectural conflicts over scope, shared data, rights or integration contracts to this role for review with the owner.
2. [Дизайнер](agents/designer.md) prepares mockups and element maps for user-facing changes to forms, reports and processors. Follow the [UI handoff](workflows/ui-design.md) for routing, review and approval. Return gaps in behavior, data or rights to the Superarchitect.
3. Микроархитектор checks the approved architecture or confirmed visual-only baseline and, when required, the matching owner-approved UI revision before detailing procedure contracts, dependencies and client/server boundaries.
4. Разработчик implements the agreed design. QA-инженер independently prepares tests and records expected outcomes before execution. Both work in parallel from the same approved contract revision. Neither may consult the other's working documents. QA tests the delivered behavior without reading Developer records.
5. Валидатор checks implementation against requirements and design, reports defects and returns them to the responsible role without editing the implementation. Route design errors to the appropriate architect.
6. QA-инженер runs tests against the implementation and reports results. If execution is unavailable, provide the owner with the tests and remaining checks for acceptance.

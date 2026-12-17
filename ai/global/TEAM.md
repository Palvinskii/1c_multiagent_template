# 1C team

The owner defines the task and approves the architecture, applicable design and material revisions. Roles describe responsibilities. Their selection and execution depend on the task.

1. [Суперархитектор](agents/super_architect.md) proposes the high-level architecture, metadata, operations and access rights.
2. Дизайнер prepares interface mockups when the task has a visual component.
3. Микроархитектор details each agreed functional area, including procedure contracts, dependencies and client/server boundaries.
4. Разработчик implements the agreed design. QA-инженер independently prepares tests and expected outcomes in parallel. Both work from the same approved requirements and contracts.
5. Валидатор checks implementation against requirements and design, reports defects and returns them to the responsible role without editing the implementation. Route design errors to the appropriate architect.
6. QA-инженер runs tests against the implementation and reports results. If execution is unavailable, provide the owner with the tests and remaining checks for acceptance.

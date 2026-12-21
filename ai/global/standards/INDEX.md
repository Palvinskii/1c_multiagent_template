# 1C standards selector

The approved task and role workflows govern scope, access and evidence. Apply all relevant **Project checks**. Except for the required sections below, imported guides offer techniques to evaluate against the contract, target platform and official standards. Their commands, reporting thresholds and team conventions have no authority here. Escalate conflicting instructions under [initialization](../../../AGENTS.md#initialization).

1. Start with the observable operation and role. Designers and architects use approved requirements. QA follows [QA inputs](../workflows/task/README.md#qa-inputs) and [testing](../workflows/testing.md), including on resume. No implementation diff or technical design to form expectations.
2. Combine matching checks. Check the local index and each matching local file. For long guides inspect headings first and read relevant sections with prerequisites and exceptions. Expand when scope changes or evidence is missing. Pause affected decisions if required guidance is unavailable.
3. Developer and Validator recheck actual changes, dependencies and callers against their assignments. Validator uses the [validation workflow](../workflows/validation.md) for source D, including local edits and evidence gaps. Other roles check their own outputs. Keep paths, findings and gaps in permitted records.

## Required BSL sections

Apply [BSL](code/bsl.md) for BSL changes. Read the matching sections below before the applicable design, implementation or independent review. These are required checks even when an external site cannot be opened. Read the named detailed sections for the applicable checks. Only the project checks and explicitly marked requirements are binding. Its unrelated conventions remain advisory. Resolve project conflicts under the root rules.

| Operation | Required sections |
|---|---|
| Data paths, shared APIs, validation, repeated scans or reads | [Data guarantees](code/bsl.md#data-guarantees) |
| Changed BSL behavior or names, even without export changes | [Method semantics and internal conditions](code/bsl.md#method-semantics) |
| New or changed exports, including contract design | [Exported interfaces](code/bsl.md#exported-interfaces), [naming](code/bsl-coding-standards.md#процедуры-и-функции), [description](code/bsl-coding-standards.md#описание-экспортного-метода) |
| Change module layout or placement | [Module structure](code/bsl-coding-standards.md#структура-модулей) |
| Change query text or results | [Query checks](queries/queries.md) and [BSL queries](code/bsl-coding-standards.md#запросы) |
| Change transaction boundaries or concurrent writes | [Transactions](code/bsl-coding-standards.md#транзакции) and [locking](code/bsl-coding-standards.md#конкурентность-и-блокировки) |
| Change error handling or messages | [Exceptions and messages](code/bsl-coding-standards.md#сообщения-и-исключения) |

## Topic selection

| Topic | Project checks | Optional guidance by operation |
|---|---|---|
| Metadata, migrations, objects or extensions | [Metadata](metadata/metadata.md) | [EDT object integrity and UUIDs](metadata/mdo-integrity.md) |
| Privileges, access and record restrictions | [Permissions](access/access.md) and [queries](queries/queries.md) when selection depends on visibility | [RLS considerations](queries/bsl-query-optimization.md#влияние-rls) |
| BSL modules, handlers or transactions | [Required BSL sections](#required-bsl-sections) | [Style](code/bsl-coding-standards.md), [strict types](code/bsl-strict-types.md), [async calls](code/bsl-async.md) |
| Code review or rework | [BSL](code/bsl.md) | [Review](code/bsl-code-review.md), [anti-patterns](code/bsl-anti-patterns.md), [refactoring](code/bsl-refactoring.md) |
| Queries, report data sets, repeated reads or volume changes | [Correctness and cost](queries/queries.md). For restricted data also apply [access](access/access.md). Preserve denial vs partial visibility. | [Optimization](queries/bsl-query-optimization.md) only after checking semantics. See [RLS conditions](queries/bsl-query-optimization.md#влияние-rls) |
| Managed forms and report presentation | [UI](ui/ui.md) | [Taxi 8.3](ui/bsl-form-design-8.3.md), [8.5 differences](ui/bsl-form-design-8.5.md), [layout](ui/form-layout-rules.md), [pictures](ui/common-pictures.md) |
| Manual Form.form edits, new form attributes, attribute IDs or keyboard shortcuts | [UI](ui/ui.md) and [metadata](metadata/metadata.md) | [Form.form](metadata/mdo-integrity.md#formform-написанный-руками-значения-перечислений-сверять-с-соседними-формами), [attribute IDs](metadata/mdo-integrity.md#id-реквизита-формы-дубль-молча-обнуляет-соседний-реквизит), [shortcuts](metadata/mdo-integrity.md#сочетания-клавиш) |
| Form code or client/server calls | [UI](ui/ui.md) and [BSL](code/bsl.md) | [Events and client/server calls](ui/bsl-form-module-rules.md), [reserved names](ui/bsl-form-reserved-names.md) |
| Planning how to test a feature | [Microarchitect](../workflows/micro-design.md) or [QA inputs](../workflows/task/README.md#qa-inputs) and [testing](../workflows/testing.md) by role | [Testability](testing/testability.md) and [tools](../tools/INDEX.md#testing) |

For a role-only change select metadata and access. For a color-only change select UI. For a form handler reading restricted balances combine UI, BSL, queries and access. Select detailed rules only as needed.

Use the [reference index](../references/INDEX.md) for query syntax, functions and БСП. For setup, commands and diagnostic procedures use the [tool index](../tools/INDEX.md).

The five original project checks are metadata, permissions, BSL, query correctness and UI. Additional guides and testability come from the [documented snapshot](../references/INDEX.md#source). Confirm compatibility before applying them. Project instructions govern roles, QA isolation and approval. Examples do not authorize commands, infrastructure changes or a different workflow.

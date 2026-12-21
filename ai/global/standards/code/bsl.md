# BSL modules and procedures

- Follow project naming, prefixes and [1C module structure](https://its.1c.ru/db/content/v8std/src/400/100/i8100455.htm). Place code in the appropriate region and execution context. Limit exports to the agreed interface. Document purpose, parameter types, mutation, return types and significant effects using [1C procedure guidance](https://its.1c.ru/db/content/v8std/src/400/100/i8100453.htm). Explain non-obvious constraints close to the code.
- Verify signatures and all affected callers against the target metadata and available platform APIs. Reuse supported project or БСП mechanisms. Keep server calls and transferred data bounded. Avoid a remote call or database lookup per row. Apply [query checks](../queries/queries.md) when reading sets of data.
- Respect transaction ownership. Keep transactions short, acquire locks consistently, handle rollback at the owning boundary and preserve diagnostic information. Avoid user interaction and long external operations within a transaction. Check partial failure, retry safety and concurrent updates where applicable.
- Check syntax, module contexts, diagnostics and changed execution paths. Exercise success and relevant failure paths without altering live data. Return unclear contracts before making behavior-changing fixes.

## Data guarantees

Trace each relevant caller to the producer and the point of use. Within a controlled path, rely on properties established by construction or earlier validation, including implicit guarantees evident from the code. Do not recheck unchanged guarantees in helpers, repeat lookups or add defensive passes without a concrete failure path. Method visibility alone proves neither trust nor exposure.

- Shared library routines (including БСП-style APIs) and application-facing entry points must validate the inputs their contract requires before relying on them. Cover user-controlled values, uncontrolled external sources and unverified legacy data at entry. Use existing enforced constraints or a common validator once per path. An independent caller must not bypass validation.
- Ask what can violate the guarantee, what has changed since it was established, and which outcome, safety property or diagnostic the check protects. Combine needed checks with processing when safe. Keep a separate pass if required to prevent partial effects. Recheck only properties that may have changed, such as current ownership after a wait. Preserve required authorization, transaction and concurrency controls.
- Preserve the failure cause. Log isolated deviations and continue only safe independent work. If corruption or false empty success is possible, stop the affected operation and preserve the prior valid result. Report material exceptions or gaps in existing evidence only.

## Method semantics

Developer and Validator independently check new and changed methods and trace the affected operation through internal helpers, including unchanged predicates that determine selection, access, writes or acknowledgement. Apply this even when no export changed. Compare each relevant name and documented promise with the approved domain, actual condition, callers, return paths and effects. Where ambiguity exists, try a boundary value that separates plausible meanings.

- If behavior matches the approved requirement but a private name misleads, correct the name and verified references within scope, preserving behavior. Check indirect uses before renaming. Route approved interface changes through the contract owner.
- If the condition admits or excludes the wrong case, report the affected criterion and a reproducing example. Renaming cannot resolve a behavior defect. If the intended scope is unclear, return the question before changing either.
- Trace failure and exception paths separately. Establish what any identifier denotes under the contract. If it can exist after failure, it cannot alone establish success. Check the relevant completion evidence or report the outcome as unconfirmed.
- Record the affected path, decisive condition, boundary result and gaps in existing role evidence. Keep internal helpers out of export totals. No separate inventory of local methods is required.

## Exported interfaces

For every new or changed exported procedure or function, including a changed result or effect under an unchanged signature, review the caller-facing description on its own. Check all applicable points.

- State purpose in domain language. Match the method name, parameters and actual permitted types and values to applicable business rules and metadata. Check an actual ambiguity at its boundary. Use the project terminology from the architecture. If the wording and scope disagree, resolve the intended domain before changing either.
- Explain each input, type, optional value and default, whether it changes and how the caller sees the change. For a function give the return type, fields of structures and collection elements, types, meaning, optionality and significant units. Use a stable documented public type if appropriate.
- Distinguish a successful empty result, missing input, refusal and failure where applicable. State how errors surface. Describe significant effects and applicable repeat behavior. Distinguish attempts from guarantees and identify how completion, failure or lack of confirmation is observed, even without a direct return value. Keep task IDs, approval references and private reasoning out of module comments.
- Then compare with the approved contract, metadata, all relevant branches, delegated effects and callers. A header, matching signature or successful diagnostic alone cannot establish correctness. Report contradictions by method. Never infer an undocumented guarantee.

Developer and Validator independently enumerate affected exports from the scoped source change against the baseline. Include all exports in new modules. Identify removals and renames for caller and compatibility review. In each existing record give the source revision, modules, checked/total, failures and unchecked methods by name with reason and next check. Distinguish failed checks from pending diagnostics. Identify the checked set by an explicit list or all exports in a named scope minus listed exceptions. Report zero only after establishing scope.

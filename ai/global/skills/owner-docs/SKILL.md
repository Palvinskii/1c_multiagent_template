---
name: owner-docs
description: Prepare or review Russian 1C architecture, contracts, specifications and handoffs for human approval and independent reuse. Use for substantive deliverables, not routine status messages or private logs.
---

# Write for the person making the decision

Apply [project records](../../PROJECT_RULES.md#readable-deliverables) within the assigned role and permitted sources. Work in the existing artifact. Keep the public contract separate from implementation details.

## Start with the decision

In plain Russian say who will do what, what they will see, what changed since the last approval and what still needs a decision. Give the recommendation, its cost and the main risk. If nothing requires approval, say what the reader can use. Separate agreed behavior, proposals, assumptions and measurements. Never reconstruct missing policy from code.

## Show how it works

Walk through one realistic operation using the names people see in 1C. Include a boundary that changes the outcome. Explain uncommon terms on first use. In the technical part map the same example to exact objects, types, responsibilities and guarantees within the reader's scope. Use a table when several states differ. Skip empty sections.

- Opaque: «По D42 применять сценарий B1, подробнее в Q18».
- Readable, for a design with an initial reconciliation: «До первой сверки поиск недоступен. Во время очередного обновления пользователь может искать по последнему готовому набору данных». State separately what happens if the initial check fails, or ask for the missing rule.
- Ambiguous: «Проверяет товар». If the operation accepts any filled item reference, write «Проверяет, что передана заполненная ссылка на номенклатуру. Вид номенклатуры не проверяет». If only goods are permitted, the same sentence describes a defect. Verify the distinction before choosing a name.

These examples illustrate wording only. Use the target project's facts. For exported interfaces apply the [export checks](../../standards/code/bsl.md#exported-interfaces). Keep internal task codes in traceability, outside API comments.

## Check before sending

Read the current text without its history. For each important outcome point to the sentence, table cell or named dependency that determines it. Try a second plausible interpretation. If both fit, narrow the wording from approved evidence or return a specific question with the consequences. Verify that the short explanation and technical detail agree. For QA check the permitted extract alone. Never fill a gap from a restricted source. Identify any unresolved point in the handoff.

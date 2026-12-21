---
name: owner-docs
description: Prepare or review Russian 1C architecture, contracts, specifications and handoffs for human approval and independent reuse. Use for substantive deliverables, not routine status messages or private logs.
---

# Write for the person making the decision

Apply [project records](../../PROJECT_RULES.md#readable-deliverables) within the assigned role and permitted sources. Work in the existing artifact. Keep the public contract separate from implementation details.

## Start with the decision

In plain Russian identify the actor or trigger, intended effect, available evidence of completion or lack of confirmation, what changed since the last approval and what still needs a decision. Give the recommendation, its cost and the main risk. If nothing requires approval, say what the reader can use. Separate agreed behavior, proposals, assumptions and measurements. Never reconstruct missing policy from code.

## Show how it works

Walk through one realistic operation using the names people see in 1C. For background work name the trigger and how the result can be checked, even if nobody sees it directly. Include a meaningful boundary when applicable. Explain uncommon terms on first use. In the technical part map the same example to exact objects, types, responsibilities and guarantees within the reader's scope. Use a table when several states differ. Skip empty sections.

- Form: replace «Доступ согласно решению» with «После утверждения заявки поле суммы доступно только для чтения».
- Report: replace «Учитываются все документы» with «Итог включает проведённые документы за выбранный период. Черновики исключены».
- Background operation: replace «Письмо доставлено» with «Почтовый сервер принял письмо. Подтверждения доставки адресату нет» when that is all the evidence shows.

These examples illustrate wording only. Use the target project's facts. For exported interfaces apply the [export checks](../../standards/code/bsl.md#exported-interfaces). Keep internal task codes in traceability, outside API comments.

## Cross-references

Use meaningful links such as «Правила расчёта срока, редакция 3, раздел „Календарь“» for navigation. State the applicable rule in the text. Keep historical citations separate from current dependencies. Prefer stable project references. Verify permitted targets and anchors from the reader's location. When a task document moves, apply [revision handling](../../workflows/task/README.md#retired-revisions) to incoming and outgoing links and illustrations. A link never authorizes archive access.

## Check before sending

Read the current text without its history. For each important outcome point to the sentence, table cell or named dependency that determines it. Try a second plausible interpretation. If both fit, narrow the wording from approved evidence or return a specific question with the consequences. Verify that the short explanation and technical detail agree. For QA check the permitted extract alone. Never fill a gap from a restricted source. Identify any unresolved point in the handoff.

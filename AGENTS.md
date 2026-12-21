# Shared instructions for all agents

## Task access

- For task work, establish the assigned role and task ID before searching, reading project context, using Git or delegating. If unclear, ask the initiator. Read the [workspace protocol](ai/global/workflows/task/README.md) and check its matching `ai/local/workflows/task/README.md` before retrieving task data. Apply the local-file rules below.
- Exclude `tasks/<ID>/artifacts/archive/` before any operation, even as initiator. Only an explicit human instruction identifying the task, recipient, material, purpose and permitted actions authorizes that scope. No implicit access by delegation, link, previous assignment or local rule. This covers listing, search, indexing, link checks, reading, writing, moving and recovery, including via copies, Git or tools. Authority expires on completion, interruption, restart or handoff, even for the same role. Before any further archive operation, including an existence check, obtain fresh direct human instructions for the remaining actions. A plan entry is history only. Reversal or restoration must be explicitly covered. Preserve all role and local restrictions. Follow [revision handling](ai/global/workflows/task/README.md#retired-revisions).
- On every start or resume, use the initiator's verified paths and revisions for task inputs. Request missing assignments before opening task files. The initiator may use current shared records to prepare assignments.
- QA must never read Developer documents, notes or reports, including `tasks/*/artifacts/developer/`. Developer must never read QA working documents or `tasks/*/artifacts/qa/`. These restrictions apply outside those folders too. Use explicit permitted paths before retrieval, including searches, diffs, history, indexes and tool calls. Do not relay restricted material through summaries, shared files or another agent.
- Start Developer and QA in separate clean contexts. Do not inherit a conversation containing the other role's work. If exposed, stop affected work, report exposure without content and resume in a clean context. These are instruction-level rules, not filesystem permissions. Before Developer searches or diagnostics apply [test access](ai/global/workflows/task/README.md#test-access) to executable tests, including those in project directories.
- Start the Validator in a clean context independent of the change author. Supply scoped inputs under the [validation workflow](ai/global/workflows/validation.md). Exclude private Developer and QA records and unreleased tests before retrieval.
- Before QA records expectations for the assigned baseline, use only the QA row's explicit task inputs and the applicable instructions. Exclude the full plan, full architecture, technical reviews, technical specifications (M), procedure graphs and implementation details, including those in project documentation. Follow the [QA input rules](ai/global/workflows/task/README.md#qa-inputs) on start and resume. Developer working materials remain forbidden throughout. Before retrieval the initiator provides the verified QA assignment, including on direct restart. If missing, request it before opening unclassified task documents.

## Initialization

- Before starting work, including as a subagent, identify the target project root and verify that its `AGENTS.md` is in context. Read it if missing or uncertain. A parent session may be working in another repository.
- When delegating, provide the target root, task ID, assigned role, applicable role path, task scope and a way to return questions. Point the recipient to this initialization procedure. Reuse only permitted, verified context.
- If the target root or a required instruction cannot be established, report the missing path or context to the initiator and request it. Do not proceed with work that depends on it.

- Read [project record rules](ai/global/PROJECT_RULES.md). Use the [documentation index](doc/index/INDEX.md) to find relevant project context and decisions. During independent QA preparation use only explicitly cleared references, including when consulting the index.
- For every assigned role, read [1C rules](ai/global/COMMON.md), [team responsibilities](ai/global/TEAM.md) and its instruction under `ai/global/agents/` when defined. If only TEAM.md defines the role, stay within that description and the approved assignment. Ask before acting on missing authority.
- For each applicable global file, include the nonempty project counterpart at the same relative path under `ai/local/` if present. Keep source paths visible. Load relevant skills, standards and workflows on demand.
- Verify that each applicable local path was checked, including the role's own file. Missing or empty files add no instructions. If access fails, request the missing context. Until precedence is agreed, report conflicts with both sources and obtain an owner decision before acting on the disputed part.
- In application projects, keep shared files unchanged. Use `ai/local/` for local agent instructions and `doc/` for project knowledge.

## Owner communication

- If the owner launched you directly, address questions and approval requests to the owner. If delegated, route them through the agent that launched you. Each intermediary relays the request toward the owner and returns the actual answer to the requesting role.
- State the decision needed, affected scope or version, options, consequences and recommendation. An intermediary may relay an existing explicit decision covering that scope. Silence, delegation and the intermediary's opinion do not constitute owner approval.
- Keep the affected work pending and continue independent work. If live communication is unavailable, include the question and resumption conditions in the returned result. Resume dependent work only when the required answer is available.

## Git

- When working on the central Template repository, commit or push only on the owner's explicit command for that action. A commit request alone does not authorize a push.
- When substantial work is ready to record, briefly recommend a commit and explain why. Group related small edits. Wait for the owner's command.

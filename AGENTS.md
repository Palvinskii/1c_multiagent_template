# Template repository

## Assemble instructions

- Read [project record rules](ai/global/PROJECT_RULES.md). Use the [documentation index](doc/index/INDEX.md) to find relevant project context and decisions.
- For a team task, read [1C rules](ai/global/COMMON.md), [team responsibilities](ai/global/TEAM.md) and the assigned role under `ai/global/agents/`.
- For each applicable global file, include the nonempty project counterpart at the same relative path under `ai/local/` if present. Keep source paths visible. Load relevant skills, standards and workflows on demand.
- Missing or empty local files add no instructions. Request any missing facts needed for a decision. Until precedence is agreed, report conflicting rules with both sources and ask the owner before acting on the disputed part.
- In application projects, keep shared files unchanged. Use `ai/local/` for local agent instructions and `doc/` for project knowledge.

## Git

- When working on the central Template repository, commit or push only on the owner's explicit command for that action. A commit request alone does not authorize a push.
- When substantial work is ready to record, briefly recommend a commit and explain why. Group related small edits. Wait for the owner's command.

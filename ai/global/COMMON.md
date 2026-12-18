# Shared 1C rules

All roles follow the root [initialization](../../AGENTS.md#initialization) and [owner communication](../../AGENTS.md#owner-communication) rules.

- Identify the target configuration, extension, version and compatibility mode before relying on platform features. Verify relevant metadata and BSL against current sources.
- Check existing project mechanisms and applicable standards. Preserve working behavior. Identify client/server boundaries and required permissions where relevant. Use the [standards selector](standards/INDEX.md) for relevant topics within role and task access limits. Consult the [tool guides](tools/INDEX.md) for operating instructions and [references](references/INDEX.md) for syntax or API lookup. Load only the needed topic and check its local counterpart.
- Distinguish verified facts, assumptions and proposals. Report unavailable checks and unresolved risks. Obtain explicit approval before updating a live database or publishing.

## Test isolation

All roles must confirm isolation before a database session that may trigger side effects, integration calls or runtime checks. A database copy alone is insufficient.

- Verify the authorized target, relevant endpoints, credentials, scheduled jobs, queues, exchanges and notifications from configuration or reliable environment records. External effects must be disabled, stubbed or confined to approved test recipients. Never probe an uncertain destination by sending data.
- Confirm permitted data, test-owned records, cleanup boundaries and recovery for non-transactional effects. Recheck after restore, target changes or uncertain resume. Record any incomplete cleanup.
- If evidence is missing, block the affected operation before the first call, inform the initiator and continue safe offline checks. Never change external settings without authorization.

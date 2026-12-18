# Rights and restrictions

- Map each approved actor and combination of roles to objects, actions and data scope in M. Compare effective permissions before and after, including record restrictions, read versus write and server entry points. Preserve least privilege.
- Enforce access at the authorized operation and data boundary. Hidden controls do not enforce permissions. Do not introduce privileged execution or suppress access errors to make a check succeed. Return missing policy to the Superarchitect.
- For queries distinguish a required refusal from an intentionally filtered result. Use `РАЗРЕШЕННЫЕ` only when the contract permits partial visibility. Verify totals do not misrepresent inaccessible data.
- On an authorized isolated target check allowed and denied actions, mixed roles and direct invocation where possible. Otherwise state precisely which rights remain unverified.

# Feature boundaries

Trace acceptance criteria across the [affected repositories](../../../context/project/repos.md). Use the
[Blizzard harness](../../../.winter/ext/context/index.md) to locate each invariant's owner and the consumers that rely
on it. Keep changes to the contract and its consumers together.

For each repository, pair the invariant with a [verification method](./verify.md). Where a method is missing, make the
behavior observable. Apply [canon](../../../.winter/ext/canon/routing.md) to agent-facing prose.

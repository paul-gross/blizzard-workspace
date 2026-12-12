# Minting operational graphs

Mint directly from the intended `blizzard-infra` revision. No release, feeding-the-dog, deployment, or restart is
needed. **Never run `blizzard hub graph sync` on our fleet**: it reconciles packaged definitions across tenants and can
supersede our `default-delivery`. Keep the existing `bas-dwf` and `adv-dwf` control graphs enabled and unchanged.

**Local rehearsal** uses a [non-live hub](../hub-data-modes.md) and its own tenant. Set `HUB_URL` and `TENANT`
explicitly to those local values. **Fleet minting** requires an operator request and
[our binding](../blizzard-binding.md) for the CLI, session, `HUB_URL` and `TENANT`. The scope is the whole tenant.

## Before minting

1. Distribute the required workspace instructions, skills and extensions first. Verify them in every affected
   [runner workspace](../instance.md#the-hosts-and-their-runners) on every host, including both `blizzard` and `winter`
   where shared. For rehearsal, verify only the local workspace. Stop if any dependency is missing.
2. Use `blizzard hub graph list --hub-url "$HUB_URL" --tenant "$TENANT"` and `blizzard hub graph get <id> --json` with
   the same flags. Save the effective IDs, inlined `definition_yaml` and policy overrides for rollback. Review the full
   graph directories against those definitions. A change under `graphs/shared/` affects every graph that inlines it.
3. Check in-flight chunks before each mint. Our hub defaults `follow_latest` to true; the **pinned mint's** override
   wins. Eligible chunks follow the newest enabled same-name mint at their next transition, falling back to its entry if
   the destination is absent. A new lane name does not repin chunks on a control graph. See
   `blizzard/docs/deployment/chunk-operations/migration.md` for explicit migration and pinning.

## Mint and verify

From the `blizzard-infra` root, run only the requested changes, once per tenant. Pass a file path so the CLI inlines
relative references. Verify each lane before changing the router:

```bash
blizzard hub graph mint graphs/snowball/graph.yaml --hub-url "$HUB_URL" --tenant "$TENANT"
blizzard hub graph mint graphs/glacier/graph.yaml --hub-url "$HUB_URL" --tenant "$TENANT"
blizzard hub graph mint graphs/default-delivery/graph.yaml --hub-url "$HUB_URL" --tenant "$TENANT"
```

After each call, use `list` and `get` as above to confirm the returned ID is effective and its name, prompts, artifacts
and routes match the intended definition. Stop on a mismatch. Verify `default-delivery` offers both new lanes alongside
`bas-dwf` and `adv-dwf`, and the controls still resolve to their original IDs.

**Rollback:** restore routing first, then affected lanes. Mint the saved inlined YAML with `graph mint -` on the same
target, restore any policy override on the new ID and repeat the checks. For a new lane without a predecessor, remove
incoming routes and account for pinned chunks before retiring it. Retiring a mint does not move chunks backwards;
inspect any that already advanced and handle explicit migrations separately.

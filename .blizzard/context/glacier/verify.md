# Feature evidence

For every affected repository, map each acceptance criterion and invariant to a declared method. Exercise shared
contracts from the consumer's side. Record the method ID where available, exact exercise, expected outcome and
observation. Name unproven claims explicitly.

| Source                                                                               | When to use it                                                                                         |
| ------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ |
| [Application and mock matrix](../../../.winter/ext/context/verification/blizzard.md) | Selecting methods at [fleet scope](../../../.winter/ext/context/verification/blizzard/pre-release.md). |
| [Evidence rules](../../../.winter/ext/context/verification/blizzard/evidence.md)     | Deciding whether a result proves the claimed behavior.                                                 |
| [Harness matrix](../../../.winter/ext/context/verifiability.md)                      | Verifying `blizzard-context` prose, including changes to what a reader does.                           |
| [Usage checks](../../../.winter/ext/usage/CONTRIBUTING.md)                           | Testing guidance against the product it describes.                                                     |
| [Repository inventory](../../../context/project/repos.md)                            | Finding other affected worktrees and their local checks.                                               |

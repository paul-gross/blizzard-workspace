# Evidence for the fix

Check every affected repository against its own declared methods. For each invariant, record the method ID where
declared, the exact exercise and the observed result. Name any gap the exercise leaves.

| Source                                                                               | When to use it                                                                                        |
| ------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------- |
| [Application and mock matrix](../../../.winter/ext/context/verification/blizzard.md) | Selecting checks at [fleet scope](../../../.winter/ext/context/verification/blizzard/pre-release.md). |
| [Harness matrix](../../../.winter/ext/context/verifiability.md)                      | Checking changed conventions, prose or routing in `blizzard-context`.                                 |
| [Usage checks](../../../.winter/ext/usage/CONTRIBUTING.md)                           | Validating operator guidance.                                                                         |
| [Repository inventory](../../../context/project/repos.md)                            | Locating other affected worktrees and their local verification guidance.                              |

# Delivery scope

Trace each acceptance criterion to its [owning repositories](../../../context/project/repos.md) and consumers. Use the
[review criteria](../../../.winter/ext/context/review-criteria.md) to identify the invariants at risk. Include changes
to agent guidance in the scope.

Classify the work before experiment assignment. Pure agent-facing guidance is harness work regardless of size. For
development, classify the whole chunk by its most demanding item.

| Class   | When it fits                                                                                           |
| ------- | ------------------------------------------------------------------------------------------------------ |
| Simple  | A localized change with a known fix and direct proof.                                                  |
| Complex | The change needs design work, coordinated changes across boundaries, or new ways to prove correctness. |

Ground the choice in the [application and mock matrix](../../../.winter/ext/context/verification/blizzard.md) and each
affected repository's own checks, including the [harness matrix](../../../.winter/ext/context/verifiability.md).

# Subsystem knowledge

One short note per subsystem, named after it: the current invariants, sharp
edges and surprising behavior that will matter again. Update a note when
the code it describes changes, replacing stale advice in place. Link to
the code and tests. Keep tutorials elsewhere.

Subsystems: `apps/core` (shared domain and sync engine), `apps/api` (Axum
relay) and `apps/cli` (capture CLI). The *why* behind a subsystem lives in
[docs/decisions/](../decisions/README.md); operating the relay lives in
[docs/runbooks/relay.md](../runbooks/relay.md). No notes yet — add the
first when a subsystem lands an invariant or sharp edge worth remembering.

---
name: next-step
description: Inspect project docs and STUDIO_STATE.md to report current phase, completed artifacts, blocking gaps, and the exact next slash command to run. Use at session start, after completing any phase/ticket, or whenever unsure what to do next.
---

# Next Step Router

Inspect actual files on disk—never rely on memory alone. Reconcile `docs/STUDIO_STATE.md` against real artifacts before recommending an action.

## Inputs to Inspect

1. `docs/STUDIO_STATE.md`
2. `docs/PAGE_INVENTORY.md` (if present)
3. `docs/CROSS_PAGE_MATRIX.md` (if present — check for `OPEN` questions)
4. `docs/ARCHITECTURE.md` (if present)
5. `docs/prds/` directory listing (compare page slugs against `docs/PAGE_INVENTORY.md`)
6. `docs/tickets/BOARD.md` (if present — check `TODO`, `IN_PROGRESS`, `DONE`, and dependencies)

## State Determination Rules

Evaluate in strict order (first unmet condition defines the active gate):

1. **`docs/PAGE_INVENTORY.md` missing or Phase 1 not `COMPLETE`:**
   - Phase: `1` (Discovery & Page Inventory)
   - Next command: `/intake-and-pages`
2. **`docs/CROSS_PAGE_MATRIX.md` missing or Phase 2 not `COMPLETE`:**
   - Phase: `2` (Cross-Page Consistency Review)
   - If `OPEN` questions exist in `docs/CROSS_PAGE_MATRIX.md`, list each `Q-*` question as a blocker and instruct the user to answer them before re-running `/cross-page-review` (or `/design-architecture` once resolved).
   - Otherwise next command: `/cross-page-review`
3. **`docs/ARCHITECTURE.md` missing or Phase 3 not `COMPLETE`:**
   - Phase: `3` (System & Backend Architecture)
   - Next command: `/design-architecture`
4. **`SIGNED_OFF` is not `true` in `docs/STUDIO_STATE.md`:**
   - Phase: `4` (Full Studio Review & Sign-Off)
   - List any `PENDING` or `CHANGES REQUESTED` agents and their recorded blockers.
   - Next command: `/studio-signoff` (or fix cited docs first if blockers point to Phase 2/3)
5. **`docs/prds/00-shared-foundation.md` missing or any page in `docs/PAGE_INVENTORY.md` lacks `docs/prds/<page-slug>.md` or Phase 5 not `COMPLETE`:**
   - Phase: `5` (Per-Page PRDs)
   - Next command: `/generate-prds`
6. **`docs/tickets/BOARD.md` missing or Phase 6 not `COMPLETE`:**
   - Phase: `6` (Atomic Tickets & Sub-Tickets)
   - Next command: `/slice-tickets`
7. **Tickets remain in `docs/tickets/BOARD.md` with status != `DONE`:**
   - Phase: `7` (Sequential Ticket Execution)
   - Find the first ticket whose status is `IN_PROGRESS`, or the highest-priority `TODO` ticket whose dependencies are all `DONE`.
   - Next command: `/run-ticket <TICKET-ID>`
8. **All tickets in `docs/tickets/BOARD.md` are `DONE`:**
   - Phase: `7` (Complete)
   - Report completion and suggest final end-to-end regression + release verification.

If `docs/STUDIO_STATE.md` drifts from files on disk, call out the exact discrepancy under **Blocking Gaps / Unresolved Questions**.

## Required Output Contract

Output ONLY this structured report—keep it crisp and copy-pasteable:

```markdown
## Studio Status

- **Current Phase:** Phase <1-7>: <Phase Name> (`SIGNED_OFF: <true|false>`)
- **Completed Artifacts & Agent Sign-Offs:**
  - <Artifact path or Sign-off status>
- **Blocking Gaps / Unresolved Questions:**
  - <None | exact missing files, OPEN Q-IDs, or agent blockers>
- **Exact Next Command to Run:**
  `<exact /command>`
```

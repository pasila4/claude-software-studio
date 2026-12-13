---
name: slice-tickets
description: Run Phase 6 (locked until Phase 5 complete) to decompose all PRDs into ordered, dependency-mapped atomic sub-tickets in docs/tickets/ with a master docs/tickets/BOARD.md.
---

# Phase 6: Atomic Tickets & Sub-Tickets

Slice `00-shared-foundation.md` and every page PRD into single-session, dependency-ordered sub-tickets before coding starts.

## Gate Check (HARD LOCK)

1. Read `docs/STUDIO_STATE.md`.
2. Verify `SIGNED_OFF` is `true` and Phase 5 is `COMPLETE` (`docs/prds/00-shared-foundation.md` and all page PRDs exist).
3. If unmet, STOP and direct the user via `/next-step`.

## Procedure

1. **Load Inputs:**
   Read `docs/ARCHITECTURE.md`, all `docs/prds/*.md` files, and `.claude/templates/TICKET_TEMPLATE.md`.

2. **Plan Dependency DAG (`staff-architect` + `product-manager` + `qa-automation-engineer`):**
   Organize epics and atomic sub-tickets cleanly:
   - `T-001` (Foundation: Repo, DB Schema & Auth) -> `T-001.1`, `T-001.2`, ...
   - `T-002` (Foundation: Design Tokens, Shared UI & API Client) -> `T-002.1`, `T-002.2`, ...
   - `T-003+` (One Epic per Page PRD): split vertically/cleanly into atomic single-session sub-tickets, e.g.:
     - `T-003.1` Backend endpoints & validation
     - `T-003.2` Shared UI components (if page introduces promoted primitives)
     - `T-003.3` Web / Mobile page implementation & state handling
     - `T-003.4` Integration & E2E tests
   - Rules for every sub-ticket:
     - Small enough to implement and verify in ONE focused session
     - Explicit `Primary Owner Agent`, `Dependencies`, `Files to Touch`, and `Definition of Done`
     - Acyclic dependency graph (no circular dependencies)

3. **Write Sub-Ticket Files:**
   Create `docs/tickets/<TICKET-ID>.md` (e.g. `docs/tickets/T-001.1.md`) for every executable sub-ticket using `.claude/templates/TICKET_TEMPLATE.md`.

4. **Write `docs/tickets/BOARD.md`:**
   Create `docs/tickets/BOARD.md` with:
   - Summary metrics (`TOTAL`, `TODO`, `IN_PROGRESS`, `DONE`, `BLOCKED`)
   - Master table: `| ID | Epic | Title | Owner Agent | Dependencies | Status | Source PRD | Ticket File |`

5. **Update `docs/STUDIO_STATE.md`:**
   - Set `TICKETS_TOTAL`, `TICKETS_DONE: 0`, `NEXT_TICKET` (first unblocked `TODO` ticket)
   - Mark Phase 6 `COMPLETE`, unlock Phase 7 (`IN_PROGRESS`), set `CURRENT_PHASE: 7`
   - Append to Gate & Decision Log

## Output Contract

Summarize total epics, total atomic sub-tickets, and the critical path, then give the exact copy-pasteable command for the first ticket:
`/run-ticket <FIRST-TICKET-ID>`

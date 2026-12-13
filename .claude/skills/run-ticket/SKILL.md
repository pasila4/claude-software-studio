---
name: run-ticket
description: Run Phase 7 sequential execution for one atomic ticket or sub-ticket (/run-ticket <TICKET-ID>), verifying dependencies, implementing via owner agent, enforcing QA + Security PASS gates, and updating BOARD.md.
---

# Phase 7: Sequential Ticket Execution

Execute **exactly one ticket or sub-ticket** per invocation (`$ARGUMENTS`), enforcing dependency order, strict file scope, automated verification, and dual QA + Security sign-off.

## Gate Check (HARD LOCK)

1. Read `docs/STUDIO_STATE.md` and `docs/tickets/BOARD.md`.
2. Verify `SIGNED_OFF` is `true` and Phase 6 is `COMPLETE`. If not, STOP and run `/next-step`.
3. Parse `<TICKET-ID>` from `$ARGUMENTS`. If missing, STOP and tell the user to run `/run-ticket <NEXT_TICKET>` (or `/next-step`).
4. Locate `<TICKET-ID>` in `docs/tickets/BOARD.md` and read `docs/tickets/<TICKET-ID>.md`:
   - If status is already `DONE`, STOP and report it is complete.
   - Check EVERY dependency listed in `BOARD.md` and `docs/tickets/<TICKET-ID>.md`. If ANY dependency does not have status `DONE`, STOP and list the incomplete dependency IDs.

## Procedure

1. **Claim Ticket:**
   Set `<TICKET-ID>` status to `IN_PROGRESS` in both `docs/tickets/BOARD.md` and `docs/tickets/<TICKET-ID>.md`.

2. **Load Context (Progressive Disclosure):**
   Read ONLY:
   - `docs/tickets/<TICKET-ID>.md`
   - Its linked `Source PRD` in `docs/prds/`
   - The referenced section of `docs/ARCHITECTURE.md`

3. **Implement Within Scope:**
   Delegate implementation to the ticket's `Primary Owner Agent` (`backend-engineer`, `frontend-engineer`, `mobile-engineer`, `design-system-architect`, or `qa-automation-engineer`).
   - Touch ONLY files listed in `Files to Touch` (plus directly required adjacent imports/tests).
   - Honor every contract, error schema, and security rule in the ticket and PRD.

4. **Verify & Gate:**
   - Run the ticket's automated checks (typecheck, lint, unit/integration/E2E tests) after the final edit.
   - Invoke `qa-automation-engineer` -> require explicit `Verdict: PASS`.
   - Invoke `security-auditor` -> require explicit `Verdict: PASS`.
   - If either returns `FAIL`, resolve every finding inside ticket scope and re-run verification + both gate checks until both return `PASS`.

5. **Close Ticket:**
   - Update `docs/tickets/<TICKET-ID>.md` (`Status: DONE`, check off Definition of Done items).
   - Update `docs/tickets/BOARD.md` (`Status: DONE`, refresh summary counts).
   - Update `docs/STUDIO_STATE.md`: increment `TICKETS_DONE`, set `NEXT_TICKET` to the next unblocked `TODO` ticket (or `None` and mark Phase 7 `COMPLETE` if all tickets are `DONE`), update `LAST_UPDATED`, and log completion.

## Output Contract

Report:
- Ticket `<TICKET-ID>` status (`DONE`)
- Exact files created/modified
- Verification commands run and observed pass counts
- `qa-automation-engineer`: `PASS` and `security-auditor`: `PASS`
- Prompt the user to run `/next-step` (and show `/run-ticket <NEXT_TICKET>` if another ticket is ready).

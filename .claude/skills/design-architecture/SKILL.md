---
name: design-architecture
description: Run Phase 3 to design system layout, DB schema, API contracts, RBAC, and cross-platform sharing in docs/ARCHITECTURE.md using staff-architect, backend-engineer, and security-auditor. Use once Phase 2 is complete with zero open questions.
---

# Phase 3: System & Backend Architecture

Design the complete technical blueprint traced 1:1 to every page and shared dependency—with zero `TBD` placeholders.

## Gate Check

1. Read `docs/STUDIO_STATE.md` and `docs/CROSS_PAGE_MATRIX.md`.
2. Verify Phase 2 status is `COMPLETE` and `OPEN_QUESTIONS_COUNT` is `0` (and no `OPEN` rows remain in `docs/CROSS_PAGE_MATRIX.md`).
3. If Phase 2 is incomplete or open questions remain, STOP, list the open questions, and instruct the user to resolve them via `/cross-page-review`.

## Procedure

1. **Read Source Context:**
   Load `docs/PAGE_INVENTORY.md`, `docs/CROSS_PAGE_MATRIX.md`, and `.claude/templates/ARCHITECTURE.md`.

2. **Co-Author Architecture with Three Specialists:**
   - `staff-architect`: Tech stack ADRs, monorepo/repo layout, boundary rules, cross-platform code-sharing strategy, state/caching/offline plan, and CI verification commands.
   - `backend-engineer`: Normalized DB schema (tables, types, PK/FK, indexes, tenant/ownership columns), concrete API endpoint/procedure contracts (request, response, error codes, pagination, idempotency), and the complete **Page-to-Endpoint Traceability Matrix** covering EVERY page slug in `docs/PAGE_INVENTORY.md`.
   - `security-auditor`: Auth/session hardening, full Role-to-Route/API RBAC matrix, input validation boundaries, rate limits, secret handling, and threat mitigations.

3. **Write `docs/ARCHITECTURE.md`:**
   Follow `.claude/templates/ARCHITECTURE.md`. Every page in `PAGE_INVENTORY.md` must appear in the Page-to-Endpoint Traceability Matrix. Remove all `TBD` placeholders.

4. **Update `docs/STUDIO_STATE.md`:**
   - Mark Phase 3 `COMPLETE`, set `CURRENT_PHASE: 4`, `SIGNED_OFF: false`, `LAST_UPDATED`.
   - Reset all 10 Studio Sign-Off Ledger statuses to `PENDING` (so any prior architecture change triggers fresh sign-off).
   - Append to Gate & Decision Log.

## Output Contract

Summarize key ADRs, DB table count, API endpoint count, and code-sharing boundaries, then instruct the user to run:
`/studio-signoff`

---
name: generate-prds
description: Run Phase 5 (locked until SIGNED_OFF: true) to generate docs/prds/00-shared-foundation.md and one self-contained PRD per page in docs/PAGE_INVENTORY.md.
---

# Phase 5: Per-Page PRDs

Generate implementation-grade PRDs for the shared foundation and every single page—strictly locked behind studio sign-off.

## Gate Check (HARD LOCK)

1. Read `docs/STUDIO_STATE.md`.
2. Verify `SIGNED_OFF` is `true` and Phase 4 is `APPROVED`.
3. If `SIGNED_OFF` is NOT `true`, STOP IMMEDIATELY. Refuse PRD generation and tell the user to complete `/studio-signoff` first.

## Procedure

1. **Load Inputs:**
   Read `docs/PAGE_INVENTORY.md`, `docs/CROSS_PAGE_MATRIX.md`, `docs/ARCHITECTURE.md`, and `.claude/templates/PAGE_PRD_TEMPLATE.md`.

2. **Generate `docs/prds/00-shared-foundation.md` (`staff-architect` + `design-system-architect`):**
   Specify everything shared across pages:
   - Monorepo/package scaffolding, env/config validation, and build/test commands
   - Design tokens (color, type, spacing, elevation) and every shared UI primitive listed in `docs/CROSS_PAGE_MATRIX.md`
   - Database connection, schema migrations, seed strategy, and auth/session middleware
   - Shared validation schemas, API client, and standard loading/error boundary wrappers

3. **Generate `docs/prds/<page-slug>.md` for Every Page (`product-manager` + `product-designer` + `design-system-architect`):**
   For **each page** in `docs/PAGE_INVENTORY.md`, if any UI layout detail, state behavior, or interaction branch is still ambiguous, resolve it via `/grill-me <page-slug>` (**one question at a time** with a recommended default) before writing the PRD. Then create `docs/prds/<page-slug>.md` using `.claude/templates/PAGE_PRD_TEMPLATE.md`:
   - Exact UI layout & responsive specification
   - Component hierarchy referencing `00-shared-foundation.md` primitives
   - All 5 interactive states (`Loading`, `Empty`, `Error`, `Offline`, `Submitting/Mutating`)
   - Exact API endpoints consumed (matching `docs/ARCHITECTURE.md` 1:1)
   - Security/RBAC checks, accessibility, edge cases, and testable acceptance criteria

4. **Verify 1:1 Coverage:**
   Confirm every page slug in `docs/PAGE_INVENTORY.md` has a matching `docs/prds/<page-slug>.md` file.

5. **Update `docs/STUDIO_STATE.md`:**
   - Set `PRDS_GENERATED` to total PRD file count (`1 + page count`)
   - Mark Phase 5 `COMPLETE`, unlock Phase 6 (`PENDING`), set `CURRENT_PHASE: 6`
   - Append to Gate & Decision Log

## Output Contract

List all generated PRD files (`00-shared-foundation.md` + per-page PRDs) and confirm 1:1 page coverage, then instruct the user to run:
`/slice-tickets`

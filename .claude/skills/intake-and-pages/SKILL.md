---
name: intake-and-pages
description: Run Phase 1 discovery to clarify product scope, target platforms, and tech stack, then map every single page/screen into docs/PAGE_INVENTORY.md. Use when starting a new project or when Phase 1 is pending.
---

# Phase 1: Discovery & Full Page Inventory

Map **every screen, state, and navigation edge** before cross-page review or architecture begins. Do not write application code.

## Gate Check

1. Read `docs/STUDIO_STATE.md`.
2. If `SIGNED_OFF: true`, warn the user that altering scope invalidates sign-off and requires re-running `/studio-signoff` before continuing. Ask for confirmation before overwriting `docs/PAGE_INVENTORY.md`.

## Procedure

1. **Sequential Discovery (`/grill-me` Style — One Question Per Turn):**
   If the user has not already supplied complete context, ask **one high-leverage question at a time** (always with a **Recommended Default** so the user can accept quickly) instead of dumping a multi-question wall. Walk sequentially through any missing items:
   - Core product idea and primary problem solved
   - User personas / roles (e.g., guest, member, admin, billing owner)
   - Target platforms (`Web`, `Mobile iOS/Android`, or `Web + Mobile`)
   - Preferred stack (e.g., Next.js, React Native/Expo, Flutter, Node/tRPC, FastAPI, Postgres/Supabase)
   - Non-negotiable constraints (offline mode, payments, multi-tenancy, real-time, compliance)
   - Any page-specific behavior or edge flow that needs clarification while designing `docs/PAGE_INVENTORY.md`
   Wait for each answer before asking the next question.

2. **Full Screen Mapping (`product-manager` + `product-designer`):**
   Read `.claude/templates/PAGE_INVENTORY.md` and delegate to `product-manager` (with `product-designer` input) to enumerate EVERY screen—never omit auth flows (sign-up, sign-in, forgot/reset password, OAuth callback), onboarding, settings, billing, error/403/404 boundaries, or admin screens.

3. **Write `docs/PAGE_INVENTORY.md`:**
   Follow `.claude/templates/PAGE_INVENTORY.md` strictly. Every page entry MUST include:
   - ID (`P-01`, `P-02`, ...), `page-slug`, Route / Screen Name, Platform
   - Auth & Role guard
   - User Goal and Core Features
   - Explicit Interactive States: **Loading**, **Empty**, **Error**, **Offline**
   - Data Required (Reads and Writes)
   - Navigation Entry Points and Exit Points

4. **Update `docs/STUDIO_STATE.md`:**
   - Set `PROJECT_NAME`, `TARGET_PLATFORMS`, `TECH_STACK`, `LAST_UPDATED`
   - Mark Phase 1 `COMPLETE`, set `CURRENT_PHASE: 2`
   - Append an entry to the Gate & Decision Log

## Output Contract

Summarize the total page count, platform/stack selection, and key auth boundaries, then tell the user to run:
`/cross-page-review`

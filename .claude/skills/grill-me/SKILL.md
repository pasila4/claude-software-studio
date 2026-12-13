---
name: grill-me
description: Interview the user one question at a time about any page, feature, UX flow, or architecture design—always offering a recommended default—until every decision branch is resolved. Use automatically whenever designing a page or resolving design ambiguity, or when the user invokes /grill-me.
---

# Grill Me: Sequential Design Interrogation

Walk the user through every design branch **one question at a time** until zero ambiguity remains. Keep designing simple—never dump a wall of questions.

## Scope Resolution

- Target from `$ARGUMENTS` (e.g., `/grill-me dashboard`, `/grill-me auth-flow`, `/grill-me architecture`).
- If `$ARGUMENTS` is empty, inspect `docs/STUDIO_STATE.md` and grill the active phase or next unclarified page/design item.

## Procedure

1. **Inspect Before Asking:**
   Read `docs/STUDIO_STATE.md`, `docs/PAGE_INVENTORY.md`, `docs/CROSS_PAGE_MATRIX.md`, and `docs/ARCHITECTURE.md` (when present) plus relevant codebase files. Never ask the user anything already answered on disk.

2. **Map the Decision Tree Silently:**
   Identify every unresolved branch for the target page/design in dependency order:
   1. **Goal & Access:** Primary user goal, roles allowed, auth guard / unauthorized fallback.
   2. **Navigation Graph:** All entry points, primary/secondary exit CTAs, back/cancel behavior.
   3. **Core Actions & Data:** Exact reads, filters/pagination, writes/mutations, optimistic vs. confirmed updates.
   4. **Interactive States:** `Loading`, `Empty`, `Error`, and `Offline` behavior.
   5. **Design System Reuse:** Which shared primitives apply vs. new shared components needed.
   6. **Edge Cases & Platform Parity:** Validation rules, destructive confirmations, desktop vs. mobile adaptations.

3. **Ask Strictly ONE Question Per Turn:**
   - Ask the single highest-leverage unresolved question on the current branch.
   - Always include a **Recommended Default** so the user can reply `"yes"`, `"default"`, or give a short correction.
   - Stop immediately after asking that single question and wait for the user's answer before moving to the next branch.

4. **Persist Decisions & Respect Studio Gates:**
   - Once all branches for the target scope are resolved, present a crisp summary of the locked design decisions.
   - Persist resolved decisions into the appropriate `docs/` artifact (`docs/PAGE_INVENTORY.md`, `docs/CROSS_PAGE_MATRIX.md`, `docs/ARCHITECTURE.md`, or `docs/prds/<page-slug>.md` ONLY when `SIGNED_OFF: true` in `docs/STUDIO_STATE.md`).
   - Never write application code or locked PRDs/tickets when `SIGNED_OFF` is not `true`.

## Per-Turn Output Contract

While grilling (until the last branch is answered), respond ONLY with:

```markdown
**Design Check — `<Target>` (`<Branch Name>`)**

<Single focused question>

- **Recommended Default:** <Concrete opinionated choice + 1-line rationale>
```

Once the final branch is resolved, summarize the locked decisions and direct the user to `/next-step` (or the next active phase command).

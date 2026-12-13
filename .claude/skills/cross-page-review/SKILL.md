---
name: cross-page-review
description: Run Phase 2 multi-agent audit across docs/PAGE_INVENTORY.md to catch dead-ends, auth gaps, DTO mismatches, and shared UI patterns, producing docs/CROSS_PAGE_MATRIX.md and clarifying questions. Use after Phase 1 or to record user answers to open questions.
---

# Phase 2: Cross-Page Consistency & Agent Interrogation

Audit the whole application surface as a connected graph—catch inconsistencies across pages before architecture locks them in.

## Gate Check

1. Read `docs/STUDIO_STATE.md` and `docs/PAGE_INVENTORY.md`.
2. If `docs/PAGE_INVENTORY.md` is missing or Phase 1 is not `COMPLETE`, STOP and direct the user to run `/intake-and-pages`.

## Procedure

1. **Resolve User Answers (If Returning to This Skill):**
   If `docs/CROSS_PAGE_MATRIX.md` already exists with `OPEN` questions and the user just supplied answers:
   - Update each answered `Q-ID` to `RESOLVED` with the user's decision in `docs/CROSS_PAGE_MATRIX.md`.
   - Propagate any resulting screen/state changes into `docs/PAGE_INVENTORY.md`.
   - Recalculate `OPEN_QUESTIONS_COUNT` in `docs/STUDIO_STATE.md`. If `0`, mark Phase 2 `COMPLETE` and set `CURRENT_PHASE: 3`. Skip to Output Contract.

2. **Convene 5 Studio Agents in Parallel:**
   Read `.claude/templates/CROSS_PAGE_MATRIX.md` and ask these 5 agents to audit `docs/PAGE_INVENTORY.md`:
   - `product-manager`: missing journey steps, role gaps, unclear business rules
   - `product-designer`: orphan screens, dead-end flows, missing Loading/Empty/Error/Offline states
   - `design-system-architect`: UI widgets appearing on 2+ pages that belong in the shared design system
   - `frontend-engineer`: web route params, auth guard mismatches, list-vs-detail DTO inconsistencies
   - `mobile-engineer`: tab/stack loop issues, deep links, offline/token handling, platform gaps

3. **Write `docs/CROSS_PAGE_MATRIX.md`:**
   Follow `.claude/templates/CROSS_PAGE_MATRIX.md`:
   - Participating Agent Audit Summary
   - Navigation Graph & Dead-End / Orphan / Auth Guard audit
   - Shared Components & Design System Candidates (2+ pages)
   - Shared State & Cross-Page Data Dependencies (cache keys, invalidations, DTO alignment)
   - Cross-Page Mismatches & Resolutions (`XPG-*`)
   - Consolidated Clarifying Questions (`Q-001`, ...) with `Status: OPEN`, `Recommended Default`, and impacted pages.
   Apply obvious non-ambiguous fixes directly to `docs/PAGE_INVENTORY.md` and note them under `XPG-*`.

4. **Update `docs/STUDIO_STATE.md`:**
   - Update `OPEN_QUESTIONS_COUNT` and `LAST_UPDATED`.
   - If `OPEN_QUESTIONS_COUNT > 0`: set Phase 2 status to `BLOCKED_ON_USER`, keep `CURRENT_PHASE: 2`.
   - If `OPEN_QUESTIONS_COUNT == 0`: mark Phase 2 `COMPLETE`, set `CURRENT_PHASE: 3`.
   - Append to Gate & Decision Log.

## Output Contract

- Report shared component candidates and resolved cross-page mismatches.
- If `OPEN_QUESTIONS_COUNT > 0`: walk through the `OPEN` questions **one at a time** using `/grill-me` style (one question per turn with its **Recommended Default**), updating each answered `Q-ID` to `RESOLVED` immediately until `OPEN_QUESTIONS_COUNT == 0`.
- If `OPEN_QUESTIONS_COUNT == 0`: instruct the user to run `/design-architecture`.

---
name: studio-signoff
description: Run Phase 4 full-studio audit across all 10 agents on PAGE_INVENTORY.md, CROSS_PAGE_MATRIX.md, and ARCHITECTURE.md, allowing vp-engineering to set SIGNED_OFF: true only when zero blockers remain.
---

# Phase 4: Full Studio Review & Sign-Off

Every discipline reviews the full blueprint before a single PRD, ticket, or source file is written. Zero blockers allowed.

## Gate Check

1. Verify `docs/PAGE_INVENTORY.md`, `docs/CROSS_PAGE_MATRIX.md`, and `docs/ARCHITECTURE.md` exist, `OPEN_QUESTIONS_COUNT` is `0`, and Phase 3 is `COMPLETE`.
2. If any prerequisite is missing, STOP and direct the user via `/next-step`.

## Procedure

1. **Convene All 9 Peer Studio Agents (Parallel Review):**
   Have each of these 9 agents inspect `docs/PAGE_INVENTORY.md`, `docs/CROSS_PAGE_MATRIX.md`, and `docs/ARCHITECTURE.md` using their `.claude/agents/<name>.md` checklist and veto rules, and return their exact `APPROVED` or `CHANGES REQUESTED` block:
   - `product-manager`
   - `product-designer`
   - `design-system-architect`
   - `staff-architect`
   - `frontend-engineer`
   - `mobile-engineer`
   - `backend-engineer`
   - `qa-automation-engineer`
   - `security-auditor`

2. **Record Peer Verdicts in `docs/STUDIO_STATE.md`:**
   Update the Studio Sign-Off Ledger for all 9 agents with `Status`, `Blockers`, and `Reviewed At`.

3. **Invoke `vp-engineering` Final Gate:**
   Have `vp-engineering` inspect the 3 planning docs plus all 9 peer verdicts:
   - **If ANY agent returned `CHANGES REQUESTED` or any blocker remains:**
     - `vp-engineering` records `CHANGES REQUESTED` in the ledger.
     - Keep `SIGNED_OFF: false`, Phase 4 `CHANGES_REQUESTED`, `CURRENT_PHASE: 4`.
     - List exact blockers, which doc/phase to fix, and instruct the user to fix them and re-run `/studio-signoff`.
   - **If ALL 9 peer agents returned `APPROVED` with `Blockers: None` AND `vp-engineering` issues `APPROVED`:**
     - `vp-engineering` updates `docs/STUDIO_STATE.md`:
       - `SIGNED_OFF: true`
       - Phase 4 status: `APPROVED`
       - Phase 5 status: `PENDING` (unlocked)
       - `CURRENT_PHASE: 5`
       - Ledger row for `vp-engineering`: `APPROVED`, `Blockers: None`
       - Gate & Decision Log entry recording studio sign-off

## Output Contract

Print the complete 10-row Sign-Off Ledger summary.
- If `SIGNED_OFF: true`: instruct the user to run `/generate-prds`.
- If `SIGNED_OFF: false`: list every numbered blocker and the exact remediation step before re-running `/studio-signoff`.

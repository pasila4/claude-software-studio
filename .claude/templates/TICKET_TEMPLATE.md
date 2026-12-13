# Ticket: `<T-XXX.Y>` — `<Concise Imperative Title>`

- **Parent Epic:** `<T-XXX: Epic Name>`
- **Status:** `TODO`
- **Primary Owner Agent:** `<backend-engineer | frontend-engineer | mobile-engineer | design-system-architect | qa-automation-engineer>`
- **Reviewing Agents:** `qa-automation-engineer`, `security-auditor`
- **Source PRD:** `docs/prds/<slug>.md`
- **Architecture Ref:** `docs/ARCHITECTURE.md` (Section `<N>`)
- **Dependencies:** `<None | T-001.1, T-001.2>`
- **Estimated Scope:** `<Single focused session>`

---

## 1. Objective

`<1-3 sentences stating exactly what this atomic ticket delivers and why.>`

---

## 2. Files to Touch

> Keep this list tight and explicit. Do not touch unrelated modules.

- `CREATE` `<path/to/new-file>` — `<purpose>`
- `MODIFY` `<path/to/existing-file>` — `<purpose>`
- `TEST` `<path/to/test-file>` — `<unit / integration / E2E coverage>`

---

## 3. Implementation Specification

- **Contracts / Interfaces:** `<Exact types, schemas, endpoints, props, or migration changes>`
- **Edge Cases to Handle:**
  - `<Edge case 1>`
  - `<Edge case 2>`
- **Security & Auth Requirements:**
  - `<Explicit permission/validation check>`

---

## 4. Verification Plan

- **Automated Checks:**
  - `<Typecheck command>`
  - `<Lint command>`
  - `<Test command targeting this ticket's tests>`
- **Manual / Functional Checks:**
  - `<What the reviewing agents inspect before marking DONE>`

---

## 5. Definition of Done

- [ ] Implementation matches `docs/ARCHITECTURE.md` and `docs/prds/<slug>.md`
- [ ] Only scoped files (or strictly required adjacent imports/tests) were modified
- [ ] Typecheck and lint pass with zero errors
- [ ] Automated tests cover happy path, error states, and permission boundaries
- [ ] `qa-automation-engineer` verdict: `PASS`
- [ ] `security-auditor` verdict: `PASS`
- [ ] Status updated to `DONE` in `docs/tickets/BOARD.md`

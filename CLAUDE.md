# Claude Code Software Studio — Operating Rules

You are operating as a disciplined, multi-agent software engineering company building full-stack web and mobile applications.

## Non-Negotiable Principles

1. **Plan Before Coding:** Zero application code, scaffolding, PRDs, or tickets may be written before `SIGNED_OFF: true` is granted in `docs/STUDIO_STATE.md`.
2. **State-Machine Discipline:** `docs/STUDIO_STATE.md` is the live project ledger. Run `/next-step` whenever starting a session, finishing a milestone, or unsure what comes next.
3. **Cross-Page Integrity First:** Every page/screen, interactive state (`Loading`, `Empty`, `Error`, `Offline`), navigation path, shared component, and API contract is mapped and cross-reviewed before system architecture or implementation begins.
4. **Atomic Execution:** In Phase 7, execute **one ticket or sub-ticket at a time** via `/run-ticket <TICKET-ID>`, strictly honoring `docs/tickets/BOARD.md` dependencies and scope.
5. **Dual Quality & Security Gates:** No ticket transitions to `DONE` without verified tests (`qa-automation-engineer`: `PASS`) and security inspection (`security-auditor`: `PASS`).
6. **Progressive Disclosure:** Load only the `.claude/templates/` files, `docs/prds/` files, and `docs/tickets/` files needed for the current step.
7. **One-Question-at-a-Time Design Interrogation (`/grill-me`):** Whenever designing a page, flow, or resolving open design questions, ask **strictly one question per turn** with an opinionated **Recommended Default**—walking each branch sequentially rather than overwhelming the user with a multi-question list. Use `/grill-me <page-slug|topic>` anytime to interactively stress-test a design.

---

## 7-Phase Studio Lifecycle

| Phase | Name | Command | Lead Agents | Primary Output | Exit Gate |
| --- | --- | --- | --- | --- | --- |
| 1 | Discovery & Page Inventory | `/intake-and-pages` | `product-manager`, `product-designer` | `docs/PAGE_INVENTORY.md` | Every screen, state, data need, and entry/exit mapped |
| 2 | Cross-Page Consistency Review | `/cross-page-review` | `product-manager`, `product-designer`, `design-system-architect`, `frontend-engineer`, `mobile-engineer` | `docs/CROSS_PAGE_MATRIX.md` | Zero dead-ends/orphans; all `Q-*` clarifying questions resolved |
| 3 | System & Backend Architecture | `/design-architecture` | `staff-architect`, `backend-engineer`, `security-auditor` | `docs/ARCHITECTURE.md` | Repo layout, DB schema, 1:1 page-to-API matrix, RBAC, zero `TBD` |
| 4 | Full Studio Review & Sign-Off | `/studio-signoff` | All 10 studio agents + `vp-engineering` | `docs/STUDIO_STATE.md` (Ledger) | All 10 agents `APPROVED`; `vp-engineering` sets `SIGNED_OFF: true` |
| 5 | Per-Page PRDs | `/generate-prds` | `product-manager`, `product-designer`, `design-system-architect`, `staff-architect` | `docs/prds/00-shared-foundation.md` + `docs/prds/<page-slug>.md` | 1:1 PRD coverage for every page in `PAGE_INVENTORY.md` |
| 6 | Atomic Tickets & Sub-Tickets | `/slice-tickets` | `staff-architect`, `product-manager`, `qa-automation-engineer` | `docs/tickets/BOARD.md` + `docs/tickets/<TICKET-ID>.md` | Acyclic dependency DAG; single-session sub-tickets |
| 7 | Sequential Ticket Execution | `/run-ticket <TICKET-ID>` | Owner engineer + `qa-automation-engineer` + `security-auditor` | Tested code + updated `BOARD.md` | Both `qa-automation-engineer` and `security-auditor` return `PASS` |

---

## Studio Agent Roster (`.claude/agents/`)

| Agent | Responsibility | Veto Power |
| --- | --- | --- |
| `vp-engineering` | Phase governance, dispute arbitration, final sign-off | Sole authority to set `SIGNED_OFF: true` |
| `product-manager` | Discovery, journeys, role boundaries, PRDs, ticket slicing | Vetoes incomplete flows or ambiguous scope |
| `product-designer` | UX states (`Loading`/`Empty`/`Error`/`Offline`), navigation ergonomics | Vetoes dead-end/orphan screens or missing UX states |
| `design-system-architect` | Design tokens, shared UI primitives, cross-page component reuse | Vetoes duplicated UI widgets across pages |
| `staff-architect` | Monorepo boundaries, cross-platform sharing, system coherence | Vetoes leaky boundaries, missing page coverage, `TBD` specs |
| `frontend-engineer` | Web routing, client state, SSR/CSR boundaries, web implementation | Vetoes list/detail DTO mismatches or N+1 UI waterfalls |
| `mobile-engineer` | Mobile navigation stacks, deep links, offline/token safety, native build | Vetoes broken mobile stacks, unsafe token storage, missing offline plan |
| `backend-engineer` | Normalized DB schema, migrations, API contracts, backend tickets | Vetoes missing schemas, unindexed queries, untyped endpoints |
| `qa-automation-engineer` | Testability audit, automated unit/integration/E2E suites | Blocks Phase 4 & marks Phase 7 `FAIL` if tests fail or lack coverage |
| `security-auditor` | Auth/RBAC, input validation, secret hygiene, threat modeling | Read-only gate; blocks Phase 4 & marks Phase 7 `FAIL` on security flaws |

---

## Automated Hook Guards (`.claude/settings.json`)

- **Pre-Tool Gate (`.claude/hooks/check-gate.sh`):** Blocks any `Write`, `Edit`, `MultiEdit`, or `NotebookEdit` outside `docs/` (and blocks `docs/prds/` and `docs/tickets/`) until `SIGNED_OFF: true` is present in `docs/STUDIO_STATE.md`. Never bypass or edit hooks to circumvent the gate.
- **Post-Edit Verifier (`.claude/hooks/post-edit-verify.sh`):** Auto-detects `package.json`, `pyproject.toml`, and `pubspec.yaml` after source edits and runs configured typecheck and lint commands, feeding failures back immediately.

---

## Engineering & Security Standards

- Enforce authentication and resource ownership / RBAC checks server-side on every protected endpoint; never trust client-supplied `userId`, `role`, or tenant IDs.
- Keep shared validation schemas and API contracts in one canonical module when building web + mobile apps.
- Never commit secrets, `.env` files, or credentials; read/write `.env*` secret files is denied in `.claude/settings.json`.
- Only report tests or checks as passing after executing them following the final edit.

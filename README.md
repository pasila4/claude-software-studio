# claude-software-studio

Turn **Claude Code** into a disciplined, multi-agent software engineering company for full-stack web and mobile applications.

Instead of jumping straight into ad-hoc file edits, `claude-software-studio` enforces **upfront planning, cross-page consistency auditing, system architecture review, and studio-wide sign-off** before a single line of application code is written.

---

## Core Philosophy

This studio combines two proven engineering patterns:

1. **Studio-Style Multi-Agent Governance** (inspired by `Claude-Code-Game-Studios`): Specialized company roles with strict veto authority, formal sign-off gates, and a `/next-step` state-machine router that inspects live project files and tells you the exact next command to run.
2. **High-Signal, Modular Skill Design** (inspired by Matt Pocock's Claude Code skills): Concise, imperative `SKILL.md` files with explicit inputs, gate checks, output contracts, and progressive disclosure into `.claude/templates/`—zero bloated prompts.

---

## Quickstart

Clone the repository, start Claude Code inside it, and run `/next-step`:

```bash
git clone https://github.com/pasila4/claude-software-studio.git
cd claude-software-studio
claude
```

Inside Claude Code:

```text
/next-step
```

`/next-step` inspects `docs/` and guides you straight into Phase 1 (`/intake-and-pages`).

### Using This Studio in an Existing or New Project Repo

Copy these four items into any target repository root:

- `CLAUDE.md`
- `.claude/` (agents, skills, hooks, templates, `settings.json`)
- `docs/STUDIO_STATE.md`

Ensure `.claude/hooks/*.sh` remain executable (`chmod +x .claude/hooks/*.sh`).

---

## The 7-Phase Lifecycle

Every project moves sequentially through seven gated phases tracked in `docs/STUDIO_STATE.md`:

```text
Phase 1: /intake-and-pages      ──▶ docs/PAGE_INVENTORY.md
   │
   ▼
Phase 2: /cross-page-review     ──▶ docs/CROSS_PAGE_MATRIX.md (+ Open Questions Q-*)
   │ (all Q-* resolved)
   ▼
Phase 3: /design-architecture   ──▶ docs/ARCHITECTURE.md
   │
   ▼
Phase 4: /studio-signoff        ──▶ 10-Agent Ledger ─▶ vp-engineering sets SIGNED_OFF: true
   │ (HARD HOOK GATE UNLOCKS CODING)
   ▼
Phase 5: /generate-prds         ──▶ docs/prds/00-shared-foundation.md + <page-slug>.md
   │
   ▼
Phase 6: /slice-tickets         ──▶ docs/tickets/BOARD.md + T-XXX.Y.md
   │
   ▼
Phase 7: /run-ticket <ID>       ──▶ One ticket at a time (Owner Agent + QA PASS + Security PASS)
```

| Phase | Command | Purpose | Primary Output |
| --- | --- | --- | --- |
| **1** | `/intake-and-pages` | Targeted product/stack discovery; map every page, state (`Loading`, `Empty`, `Error`, `Offline`), data need, and entry/exit point | `docs/PAGE_INVENTORY.md` |
| **2** | `/cross-page-review` | Multi-agent graph audit for dead-ends, orphan screens, auth guard mismatches, DTO skew, and shared UI candidates | `docs/CROSS_PAGE_MATRIX.md` |
| **3** | `/design-architecture` | Design folder layout, normalized DB schema, 1:1 page-to-endpoint API contracts, RBAC, and web/mobile code-sharing strategy | `docs/ARCHITECTURE.md` |
| **4** | `/studio-signoff` | Full 10-agent review; `vp-engineering` grants `SIGNED_OFF: true` in `docs/STUDIO_STATE.md` only when zero blockers remain | `docs/STUDIO_STATE.md` |
| **5** | `/generate-prds` | Locked until `SIGNED_OFF: true`; creates `00-shared-foundation.md` and one self-contained PRD per page | `docs/prds/*.md` |
| **6** | `/slice-tickets` | Breaks PRDs into ordered, dependency-mapped single-session sub-tickets (`T-001.1`, `T-002.3`, ...) | `docs/tickets/BOARD.md` + `T-*.md` |
| **7** | `/run-ticket <TICKET-ID>` | Executes one ticket at a time after checking dependencies, requiring `PASS` from both QA and Security before `DONE` | Tested code + `BOARD.md` |

At any point, run `/next-step` to inspect live artifacts, view any blocking gaps or open clarifying questions, and get the exact copy-pasteable next command.

### Interactive Design Interrogation (`/grill-me`)

Designing pages and resolving ambiguity happens **one question at a time**:

- Run `/grill-me` (or `/grill-me <page-slug>`) at any point—or let `/intake-and-pages`, `/cross-page-review`, and `/generate-prds` invoke its loop automatically.
- For each page or feature being designed, Claude inspects existing `docs/` first, walks sequentially through unresolved branches (goal & auth, navigation, reads/writes, interactive states, shared components, edge cases), and asks **strictly one question per turn** paired with a **Recommended Default** so you can simply reply `"yes"` or adjust it.

---

## Studio Agent Roster (`.claude/agents/`)

| Agent | Model | Core Responsibility | Gate / Veto Authority |
| --- | --- | --- | --- |
| `vp-engineering` | `fable` | Phase governance & dispute arbitration | Sole authority to set `SIGNED_OFF: true` |
| `product-manager` | `sonnet` | Discovery, journeys, PRDs, ticket slicing | Blocks incomplete journeys or scope gaps |
| `product-designer` | `sonnet` | UX flows, navigation, state parity | Blocks orphan/dead-end screens or missing states |
| `design-system-architect` | `opus` | Design tokens & shared UI primitives | Blocks duplicated UI components across pages |
| `staff-architect` | `fable` | Monorepo layout, boundaries, code sharing | Blocks leaky boundaries or `TBD` architecture |
| `frontend-engineer` | `opus` | Web routing, state, client implementation | Blocks DTO mismatches or N+1 UI waterfalls |
| `mobile-engineer` | `opus` | Mobile stacks, deep links, offline & tokens | Blocks broken native navigation or unsafe storage |
| `backend-engineer` | `opus` | DB schema, migrations, API implementation | Blocks missing schemas or untyped endpoints |
| `qa-automation-engineer` | `sonnet` | Testability review & automated test suites | Mandatory `PASS` gate on every `/run-ticket` |
| `security-auditor` | `fable` | Read-only RBAC, validation & threat audit | Mandatory `PASS` gate on every `/run-ticket` |

---

## Automated Quality & Gate Hooks (`.claude/hooks/`)

Configured in `.claude/settings.json`:

- **`check-gate.sh` (`PreToolUse` on `Write|Edit|MultiEdit|NotebookEdit`)**
  - Allows planning writes inside `docs/` (excluding `docs/prds/` and `docs/tickets/`) during Phases 1–4.
  - Exits with code `2` (hard block) on any write outside `docs/`—as well as `docs/prds/` and `docs/tickets/`—until `SIGNED_OFF: true` is recorded in `docs/STUDIO_STATE.md`.
- **`post-edit-verify.sh` (`PostToolUse` on `Write|Edit|MultiEdit`)**
  - Skips markdown/docs edits cleanly.
  - Walks up from edited files to auto-detect `package.json` (`npm`/`pnpm`/`yarn`/`bun` typecheck + lint), `pyproject.toml` (`ruff`/`mypy`/`pyright`), or `pubspec.yaml` (`flutter analyze`/`dart analyze`).
  - Feeds compiler and lint diagnostics directly back to Claude (`exit 2`) whenever a check fails.

---

## Repository Structure

```text
claude-software-studio/
├── README.md
├── LICENSE
├── CLAUDE.md
├── .claude/
│   ├── settings.json
│   ├── agents/
│   │   ├── vp-engineering.md
│   │   ├── product-manager.md
│   │   ├── product-designer.md
│   │   ├── design-system-architect.md
│   │   ├── staff-architect.md
│   │   ├── frontend-engineer.md
│   │   ├── mobile-engineer.md
│   │   ├── backend-engineer.md
│   │   ├── qa-automation-engineer.md
│   │   └── security-auditor.md
│   ├── skills/
│   │   ├── next-step/SKILL.md
│   │   ├── grill-me/SKILL.md
│   │   ├── intake-and-pages/SKILL.md
│   │   ├── cross-page-review/SKILL.md
│   │   ├── design-architecture/SKILL.md
│   │   ├── studio-signoff/SKILL.md
│   │   ├── generate-prds/SKILL.md
│   │   ├── slice-tickets/SKILL.md
│   │   └── run-ticket/SKILL.md
│   ├── hooks/
│   │   ├── check-gate.sh
│   │   └── post-edit-verify.sh
│   └── templates/
│       ├── STUDIO_STATE.md
│       ├── PAGE_INVENTORY.md
│       ├── CROSS_PAGE_MATRIX.md
│       ├── ARCHITECTURE.md
│       ├── PAGE_PRD_TEMPLATE.md
│       └── TICKET_TEMPLATE.md
└── docs/
    └── STUDIO_STATE.md
```

---

## License

MIT — see [LICENSE](LICENSE).

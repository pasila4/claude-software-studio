# Cross-Page Consistency Matrix

> Generated in Phase 2 (`/cross-page-review`) by `product-manager`, `product-designer`, `design-system-architect`, `frontend-engineer`, and `mobile-engineer`.
> All `OPEN` clarifying questions must be resolved before Phase 3 (`/design-architecture`) begins.

## 1. Participating Agent Audit Summary

| Agent | Focus Area | Key Findings | Status |
| --- | --- | --- | --- |
| `product-manager` | Journey completeness, edge flows, role boundaries | `<Summary>` | `<Reviewed / Flagged>` |
| `product-designer` | State parity, dead-ends, error/empty consistency | `<Summary>` | `<Reviewed / Flagged>` |
| `design-system-architect` | Shared UI patterns, layout primitives, token needs | `<Summary>` | `<Reviewed / Flagged>` |
| `frontend-engineer` | Web routes, auth guards, URL state, data shape match | `<Summary>` | `<Reviewed / Flagged>` |
| `mobile-engineer` | Mobile navigation stacks, deep links, offline parity | `<Summary>` | `<Reviewed / Flagged>` |

---

## 2. Navigation Graph & Flow Integrity

| From Page (`slug`) | Trigger / Action | To Page (`slug`) | Auth Guard Behavior | Verified? |
| --- | --- | --- | --- | --- |
| `<source-slug>` | `<CTA / link / redirect>` | `<target-slug>` | `<Redirect to /login if unauth>` | `YES / ISSUE` |

### Dead-End & Orphan Screen Audit
- **Orphan Screens (no inbound entry):** `<None or list>`
- **Dead-End Screens (no clear exit/back/next path):** `<None or list>`
- **Auth Guard Inconsistencies:** `<None or list>`

---

## 3. Shared Components & Design System Candidates

> Patterns appearing on 2+ pages must be promoted to `00-shared-foundation.md` rather than duplicated per page.

| Component Name | Used On Pages (`slugs`) | Platform Scope | Variants / Props Needed | Tokens / Accessibility Notes |
| --- | --- | --- | --- | --- |
| `<e.g., AppShell>` | `<dashboard, settings, ...>` | `<Web + Mobile>` | `<nav items, user badge>` | `<Keyboard nav, safe-area insets>` |

---

## 4. Shared State & Cross-Page Data Dependencies

| Data / State Domain | Producer Pages | Consumer Pages | Shape / Cache Contract | Invalidation / Sync Rule |
| --- | --- | --- | --- | --- |
| `<e.g., AuthSession>` | `sign-in`, `sign-up` | All auth pages | `{ userId, role, orgId }` | `<Clear all queries on sign-out>` |
| `<e.g., ItemSummary vs ItemDetail>` | `items-list` | `item-detail`, `item-edit` | `<Aligned DTO fields>` | `<Invalidate list & detail on mutation>` |

---

## 5. Cross-Page Mismatches & Resolutions

| Issue ID | Category | Affected Pages | Description of Mismatch | Agreed Resolution |
| --- | --- | --- | --- | --- |
| `XPG-001` | `<Data Shape / Auth / UX / Component>` | `<slugs>` | `<What conflicted>` | `<How it is resolved>` |

---

## 6. Consolidated Clarifying Questions for the User

> Resolve every question marked `OPEN` before running `/design-architecture`.

| Q-ID | Raised By | Question | Impacted Pages / Architecture | Recommended Default | Status | User Resolution |
| --- | --- | --- | --- | --- | --- | --- |
| `Q-001` | `<agent>` | `<Targeted high-leverage question>` | `<slugs / schema>` | `<Opinionated default>` | `OPEN` | `-` |

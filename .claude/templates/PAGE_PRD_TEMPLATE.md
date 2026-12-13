# PRD: `<Page / Foundation Title>`

- **PRD ID / Slug:** `<00-shared-foundation | page-slug>`
- **Route / Screen Name:** `<e.g., /dashboard | DashboardScreen | Shared Foundation>`
- **Platforms:** `<Web | Mobile | Web + Mobile>`
- **Auth & Roles:** `<Public | Authenticated | Role: ...>`
- **Source References:** `docs/PAGE_INVENTORY.md`, `docs/CROSS_PAGE_MATRIX.md`, `docs/ARCHITECTURE.md`

---

## 1. Objective & User Stories

- **Primary User Goal:** `<Concise goal statement>`
- **User Stories:**
  - As a `<role>`, I want `<action>`, so that `<outcome>`.

---

## 2. UI Layout & Responsive Specification

- **Layout Structure:** `<Header, sidebar/tabs, primary content region, secondary panels, sticky actions>`
- **Responsive Breakpoints / Platform Rules:**
  - **Desktop (`>= 1024px`):** `<Grid/columns, density>`
  - **Mobile Web / Native (`< 768px`):** `<Single column, bottom sheets, safe-area insets>`

---

## 3. Component Hierarchy

### Shared Design-System Components Used
- `<ComponentName>` — `<Variant / props / behavior>`

### Page-Specific Components
- `<PageContainer>`
  - `<SubComponentA>` — `<Responsibility, props>`
  - `<SubComponentB>` — `<Responsibility, props>`

---

## 4. Interactive States & Behavior

| State | Trigger Condition | Visual & Functional Behavior |
| --- | --- | --- |
| **Loading** | Initial fetch / transition | `<Exact skeleton or shimmer structure>` |
| **Empty** | Zero matching records | `<Message, visual cue, primary CTA>` |
| **Error** | Network / 4xx / 5xx failure | `<Error banner/screen + retry action>` |
| **Offline** | No connectivity | `<Cached display / disabled write controls + banner>` |
| **Submitting / Mutating** | User triggers action | `<Disabled button, pending indicator, optimistic behavior>` |

---

## 5. Data Requirements & API Contracts

| Operation | Endpoint / Procedure | Request / Query Params | Response Fields Used | Cache Key & Invalidation |
| --- | --- | --- | --- | --- |
| `<Load data>` | `<GET /api/v1/...>` | `<params>` | `<fields>` | `<Invalidate on ...>` |

---

## 6. Navigation & Deep Linking

- **Inbound Entry Points:** `<Routes, redirects, notifications, deep links>`
- **Outbound Exits:** `<Target route/screen for every link and CTA>`
- **Guard Behavior:** `<Redirect target when unauthenticated or unauthorized>`

---

## 7. Security, Validation & Edge Cases

- **Authorization Checks:** `<Client route guard + backend enforcement>`
- **Form / Input Validation:** `<Client & server schema rules>`
- **Boundary Edge Cases:**
  - `<Long strings, zero/negative numbers, concurrent edits, stale tokens, back-button state>`

---

## 8. Accessibility & Quality Requirements

- Semantic landmarks, heading order, keyboard navigation, visible focus rings
- Screen-reader labels on icon-only controls and live regions for async status
- Minimum touch target size (`44x44pt` mobile / `44x44px` touch web) and color contrast (`>= 4.5:1`)

---

## 9. Acceptance Criteria

- [ ] `<Testable criterion 1 (happy path)>`
- [ ] `<Testable criterion 2 (auth/permission boundary)>`
- [ ] `<Testable criterion 3 (loading/empty/error/offline states)>`
- [ ] `<Testable criterion 4 (cross-page navigation & cache sync)>`

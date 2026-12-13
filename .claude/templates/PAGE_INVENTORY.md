# Page & Screen Inventory

> Complete functional map of every page/screen in the application.
> Generated in Phase 1 (`/intake-and-pages`) and audited in Phase 2 (`/cross-page-review`).

## 1. Product & Stack Context

- **Product Name:** `<Name>`
- **Target Users / Personas:** `<List primary personas and roles>`
- **Core Value Proposition:** `<1-2 sentence summary>`
- **Target Platforms:** `<Web | Mobile (iOS/Android) | Web + Mobile>`
- **Chosen Stack:**
  - **Web:** `<e.g., Next.js App Router, TypeScript, Tailwind CSS>`
  - **Mobile:** `<e.g., React Native / Expo, Flutter, or N/A>`
  - **Backend / API:** `<e.g., Node/tRPC, Next.js Route Handlers, FastAPI, Supabase>`
  - **Database / Auth:** `<e.g., PostgreSQL + Drizzle/Prisma, Supabase Auth/Clerk>`

---

## 2. Global Navigation & Access Boundaries

- **Public Routes / Screens:** `<List unauthenticated pages>`
- **Authenticated Routes / Screens:** `<List standard logged-in pages>`
- **Role-Gated / Admin Routes / Screens:** `<List role-restricted pages + required role>`
- **Primary Navigation Shell:** `<Top nav / bottom tabs / sidebar / modal flows>`

---

## 3. Page & Screen Index

| ID | Page Slug | Route / Screen Name | Platform | Auth / Role | User Goal |
| --- | --- | --- | --- | --- | --- |
| P-01 | `landing` | `/` (Landing) | Web | Public | Understand product and start onboarding |
| P-02 | `sign-in` | `/login` (Sign In) | Web + Mobile | Public | Authenticate into account |

---

## 4. Detailed Page Specifications

> Duplicate this section for **every single page/screen** listed in Section 3. Do not skip interactive states or entry/exit links.

### `[P-01]` `<Screen Title>` (`<page-slug>`)

- **Route / Screen Name:** `<e.g., /dashboard | DashboardScreen>`
- **Platform:** `<Web | Mobile | Web + Mobile>`
- **Auth & Roles:** `<Public | Authenticated | Role: admin>`
- **User Goal:** `<What the user is trying to accomplish here>`
- **Core Features:**
  - `<Feature 1>`
  - `<Feature 2>`
- **Interactive States:**
  - **Loading:** `<Skeletons, spinners, progressive hydration behavior>`
  - **Empty:** `<Empty state copy, illustration/CTA when no records exist>`
  - **Error:** `<Inline vs toast vs full-screen retry behavior on API/network failure>`
  - **Offline:** `<Cached read-only view, queued mutations, or explicit offline banner>`
- **Data Required:**
  - **Reads:** `<Entities, filters, pagination, real-time subscriptions>`
  - **Writes / Mutations:** `<Forms, actions, optimistic updates>`
- **Navigation:**
  - **Entry Points:** `<Which pages, deep links, or redirects bring users here>`
  - **Exit Points:** `<Every link, button, or redirect leaving this page>`
- **Edge Cases & Notes:**
  - `<Boundary conditions, permissions edge cases, mobile keyboard/viewport notes>`

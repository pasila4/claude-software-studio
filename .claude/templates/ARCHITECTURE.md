# System & Backend Architecture

> Authored in Phase 3 (`/design-architecture`) by `staff-architect`, `backend-engineer`, and `security-auditor`.
> Every table, endpoint, auth rule, and module boundary must trace directly to `docs/PAGE_INVENTORY.md` and `docs/CROSS_PAGE_MATRIX.md`.

## 1. Architectural Decisions & Stack

- **Monorepo / Repo Strategy:** `<Single repo / Turborepo / Nx / Polyglot>`
- **Primary Languages & Frameworks:**
  - Web: `<Framework + version target>`
  - Mobile: `<Framework + version target or N/A>`
  - Backend: `<Runtime + API framework>`
  - Database & ORM: `<Database + ORM/migration tool>`
  - Auth & Session Strategy: `<JWT / Session cookie / OAuth / Provider>`
- **Key Architecture Decision Records (ADRs):**
  - **ADR-001:** `<Decision, rationale, tradeoffs>`

---

## 2. Repository & Module Layout

```text
<exact planned folder structure, e.g.:>
apps/
  web/
  mobile/
  api/
packages/
  shared-types/
  api-client/
  ui/
```

### Boundary Rules
- `<Rule 1: e.g., apps/web and apps/mobile never import server DB clients directly>`
- `<Rule 2: e.g., all request/response schemas live in packages/shared-types>`

---

## 3. Cross-Platform Code-Sharing Strategy

| Layer | Shared? | Location | Platform-Specific Adaptation |
| --- | --- | --- | --- |
| Domain types & validation schemas | `YES / NO` | `<path>` | `<e.g., Zod schemas shared across API, web, mobile>` |
| API client & query hooks | `YES / NO` | `<path>` | `<Token storage adapter per platform>` |
| Design tokens | `YES / NO` | `<path>` | `<CSS vars on web / StyleSheet or Theme on mobile>` |
| UI components | `NO / PARTIAL` | `<path>` | `<Platform-native primitives>` |

---

## 4. Database Schema & Relationships

### Entity-Relationship Overview
- `<Entity A>` 1──* `<Entity B>` (`<cascade/restrict rule>`)

### Tables / Collections

#### `<table_name>`
| Column | Type | Constraints | Notes / Index |
| --- | --- | --- | --- |
| `id` | `uuid` | `PK, default gen_random_uuid()` | Primary key |
| `created_at` | `timestamptz` | `NOT NULL, default now()` | Indexed for sorting |

- **Indexes:** `<Composite / unique / partial indexes>`
- **Row-Level / Tenant Isolation:** `<How tenant or user ownership is enforced>`

---

## 5. API Contracts & Page-to-Endpoint Mapping

### 5.1 Page-to-Endpoint Traceability Matrix

> Every page in `docs/PAGE_INVENTORY.md` must appear below. No orphan endpoints, no unserved pages.

| Page Slug | Endpoints / Procedures Consumed | Auth Required | Notes |
| --- | --- | --- | --- |
| `<page-slug>` | `GET /api/v1/...`, `POST /api/v1/...` | `Public / Auth (Role)` | `<Loading / pagination notes>` |

### 5.2 Endpoint Specifications

#### `<METHOD /api/v1/resource>` (or `<router.procedure>`)
- **Purpose:** `<What it does>`
- **Auth & RBAC:** `<Required session + role/ownership check>`
- **Request Schema:**
  ```json
  {
    "exampleField": "string"
  }
  ```
- **Success Response (`200` / `201`):**
  ```json
  {
    "data": {}
  }
  ```
- **Error Responses:** `400 VALIDATION_ERROR`, `401 UNAUTHORIZED`, `403 FORBIDDEN`, `404 NOT_FOUND`, `409 CONFLICT`
- **Idempotency / Rate Limiting:** `<Rules>`

---

## 6. Authentication, Authorization & RBAC Matrix

| Role | Allowed Routes / Screens | Allowed API Actions | Data Ownership Rule |
| --- | --- | --- | --- |
| `guest` | `<Public routes>` | `<Public endpoints>` | `None` |
| `member` | `<Authenticated routes>` | `<Self-scoped CRUD>` | `record.user_id == auth.user_id` |
| `admin` | `<All + admin routes>` | `<Org-wide management>` | `record.org_id == auth.org_id` |

---

## 7. State Management, Caching & Offline Strategy

- **Server State:** `<e.g., TanStack Query / SWR / Riverpod — cache keys & invalidation>`
- **Client / UI State:** `<URL search params, form state, local ephemeral store>`
- **Offline & Retry Strategy:** `<Web vs mobile cache persistence, mutation queue or read-only fallback>`

---

## 8. Security Controls & Threat Mitigations

- **Input Validation:** `<Strict schema validation at every boundary>`
- **Auth & Session Hardening:** `<HTTP-only cookies / secure storage / token rotation / CSRF>`
- **Secret Management:** `<Env vars, never bundled into client>`
- **Abuse & Rate Limiting:** `<Auth endpoints, uploads, webhooks>`
- **Audit Logging & PII Handling:** `<What is logged and what is redacted>`

---

## 9. Verification & CI Strategy

- **Typecheck & Lint:** `<Exact commands>`
- **Unit & Integration Tests:** `<Test runner + DB test strategy>`
- **E2E / UI Tests:** `<Playwright / Detox / Maestro / Patrol>`
- **Security Checks:** `<Dependency audit, authz test cases>`

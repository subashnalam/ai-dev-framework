# Rejected Ideas & Failed Approaches

**Purpose**: Document approaches we tried and REJECTED. Prevents future agents from attempting the same failed solutions.

**Critical**: Read this before proposing any "new" approach — it may have already been tried and failed.

---

## REJECTED: [Idea Name]

**Date Attempted**: [YYYY-MM-DD]  
**Attempted By**: [Agent or user]  
**Status**: `REJECTED | RECONSIDERED_LATER`  
**Severity**: `CRITICAL | HIGH | MEDIUM | LOW`

[Severity indicates how important it is to NOT repeat this mistake: CRITICAL = could break production, HIGH = wastes days, MEDIUM = wastes hours, LOW = minor detour]

### What We Tried

[Clear description of the approach that was attempted]

**Implementation** (if code was written):

```[language]
[Example of what was tried]
```

### Why It Seemed Like a Good Idea

[The rationale that made this seem promising]

**Expected benefits**:

- [Benefit 1 we hoped for]
- [Benefit 2 we hoped for]

**Inspiration**: [Where did this idea come from? Tutorial? Blog post? Docs?]

### What Actually Happened

[Concrete description of the failure or problems encountered]

**Problems encountered**:

- [Problem 1]
- [Problem 2]
- [Problem 3]

**Impact**:

- Time wasted: [Hours/days]
- Code thrown away: [Lines or files]
- User impact: [If any]

### Why It Failed

**Root cause**:
[Technical reason this didn't work]

**Fundamental blocker**:
[The core issue that makes this approach non-viable]

**Why we didn't see this coming**:
[What was missing from our analysis?]

### What We Did Instead

**Actual solution**:
[What approach DID work]

**Why this worked**:
[Why the alternative succeeded where this failed]

**Documented in**:
[Link to decision or engineering-memory entry]

### Lesson Learned

**Never attempt this again because**:
[One-sentence takeaway — the core lesson]

**If someone proposes this in the future, remind them**:
[What to say to prevent repeating this mistake]

### Could This Work in the Future?

**Reconsidered if**:
[Under what circumstances might this become viable?]

**Monitoring for**:
[What tech changes or project changes would make us reconsider?]

**Status**: `REJECTED_PERMANENTLY | REJECTED_FOR_NOW`

---

## REJECTED: [Another Failed Idea]

[Same structure]

---

## Common Types of Rejected Ideas

### Architecture

- Architectural patterns that didn't fit
- Database choices that didn't scale
- State management approaches that caused issues

### Implementation

- Design patterns that added complexity
- Optimization attempts that backfired
- Refactoring approaches that broke things

### Third-Party

- Libraries that didn't meet needs
- Services that had hidden limitations
- Tools that didn't integrate well

### Features

- Feature designs that users rejected
- UX approaches that tested poorly
- Performance optimizations that didn't help

---

## Example Entry

## REJECTED: Using Local Storage for Shopping Cart

**Date Attempted**: 2024-01-12  
**Attempted By**: Agent-Alpha  
**Status**: `REJECTED`  
**Severity**: `HIGH`

### What We Tried

Store shopping cart items in browser localStorage to persist cart across sessions without requiring login.

**Implementation**:

```typescript
// Tried approach - localStorage for cart
function saveCart(items: CartItem[]) {
  localStorage.setItem("cart", JSON.stringify(items));
}

function loadCart(): CartItem[] {
  const cart = localStorage.getItem("cart");
  return cart ? JSON.parse(cart) : [];
}
```

### Why It Seemed Like a Good Idea

Great user experience — cart persists even after closing browser, no login required, fast access, works offline.

**Expected benefits**:

- Frictionless shopping (no login barrier)
- Works offline
- Instant cart loading
- Simple implementation

**Inspiration**: Common e-commerce pattern, used by many sites.

### What Actually Happened

**Problems encountered**:

- Cart could not sync across devices (user adds on phone, doesn't see on desktop)
- No way to recover cart if user clears localStorage or uses incognito
- Security risk — anyone with access to device can see/modify cart
- No inventory validation (items could be out of stock by checkout time)
- Cart abandoned tracking broken (no server-side record)

**Impact**:

- Time wasted: 2 days (implementation + testing + rollback)
- Code thrown away: ~300 lines
- User impact: 5 test users confused about missing cart items across devices

### Why It Failed

**Root cause**:
Cart is not truly "local" state — it's shared state that needs to sync across devices and sessions. Treating it as local broke multi-device experience.

**Fundamental blocker**:
Cannot sync localStorage across devices/browsers without backend. Users expect cart to follow them everywhere.

**Why we didn't see this coming**:
Focused on "simple implementation" over user journey. Didn't consider multi-device use case thoroughly.

### What We Did Instead

**Actual solution**:
Store cart server-side, either:

- In database for logged-in users
- In session (cookie-based) for anonymous users
- localStorage as cache only (sync from server on load)

```typescript
// Server-side cart with localStorage cache
async function syncCart() {
  const serverCart = await fetchCartFromServer();
  localStorage.setItem("cart_cache", JSON.stringify(serverCart));
  return serverCart;
}

function loadCart() {
  // Load from cache immediately
  const cached = localStorage.getItem("cart_cache");
  const cart = cached ? JSON.parse(cached) : [];

  // Sync from server in background
  syncCart();

  return cart;
}
```

**Why this worked**:

- Cart syncs across devices
- Can track abandoned carts
- Can validate inventory server-side
- Still fast (localStorage as cache)

**Documented in**:
`.ai/decisions/architecture.md` — State Management section

### Lesson Learned

**Never attempt this again because**:
Shopping cart is shared state across devices, not local state. Treating it as local breaks multi-device experience.

**If someone proposes this in the future, remind them**:
"We tried localStorage-only cart in Jan 2024. Failed because users expect cart to sync across devices. See rejected-ideas.md."

### Could This Work in the Future?

**Reconsidered if**:

- Project explicitly single-device only (mobile-only kiosk app)
- User expectations change (unlikely)

**Monitoring for**:
N/A — this is fundamentally flawed for multi-device use cases.

**Status**: `REJECTED_PERMANENTLY` for multi-device apps

---

## REJECTED: GraphQL Instead of REST

**Date Attempted**: 2024-02-05  
**Status**: `REJECTED_FOR_NOW`  
**Severity**: `MEDIUM`

### What We Tried

Migrate API from REST to GraphQL to eliminate over-fetching and reduce number of endpoints.

**Implementation**:
Set up Apollo Server, started converting REST endpoints to GraphQL resolvers.

### Why It Seemed Like a Good Idea

GraphQL promised:

- Single endpoint for all data
- No over-fetching
- Strongly typed schema
- Better frontend developer experience

**Expected benefits**:

- Fewer API calls
- Smaller payloads
- Type safety across stack

**Inspiration**: Industry trend, used by Facebook, GitHub, etc.

### What Actually Happened

**Problems encountered**:

- Steep learning curve for team (3 days just understanding basics)
- Added complexity (Apollo Server + client + schema + resolvers)
- Caching strategy became more complex
- Existing REST clients would break (mobile app, third-party integrations)
- Bundle size increased (+80KB for Apollo Client)
- Lost REST caching (HTTP caching, CDN)

**Impact**:

- Time wasted: 5 days
- Code thrown away: Complete GraphQL implementation
- User impact: None (caught before production)

### Why It Failed

**Root cause**:
Problem was not "we need GraphQL features" — problem was "a few endpoints over-fetch". GraphQL was over-engineering.

**Fundamental blocker**:

- Team unfamiliar with GraphQL
- Existing ecosystem built around REST
- Over-fetching only a problem for 2-3 endpoints
- Cost/benefit ratio poor

**Why we didn't see this coming**:
Jumped on trend without analyzing if our specific problems warranted GraphQL complexity.

### What We Did Instead

**Actual solution**:
Optimized the 3 over-fetching REST endpoints with query parameters:

```typescript
// Instead of returning everything
GET /api/posts → returns all post fields

// Added field selection
GET /api/posts?fields=id,title,createdAt → returns only requested fields
```

**Why this worked**:

- Solved over-fetching problem
- Kept familiar REST patterns
- No new dependencies
- Took 2 hours vs 5 days

**Documented in**:
`.ai/decisions/architecture.md` — API design

### Lesson Learned

**Never attempt this again because**:
GraphQL is powerful but adds significant complexity. Only justified if you have complex, graph-like data with many relationships and heavy frontend data requirements.

**If someone proposes this in the future, remind them**:
"We attempted GraphQL in Feb 2024. Complexity not justified for our use case. Optimized REST endpoints solved the problem much faster."

### Could This Work in the Future?

**Reconsidered if**:

- App grows to +50 endpoints with complex relationships
- Mobile team strongly requests it
- We hire GraphQL experts

**Monitoring for**:

- Number of REST endpoints (if >50, reconsider)
- Complaints about over-fetching (if frequent, reconsider)

**Status**: `REJECTED_FOR_NOW` (might make sense at larger scale)

---

## REJECTED: TypeScript

**Just kidding.** TypeScript is great and we would never reject it. 😄

[Use this space to document real rejected ideas, not jokes]

---

## Usage Guidelines

### When to Add Entry

**Add when**:

- Significant time wasted (>4 hours)
- Approach seemed promising but failed
- Mistake likely to be repeated
- Team debate about approach (document losing side)

**Don't add when**:

- Simple bug or typo
- Obvious failure (everyone knew it wouldn't work)
- Extremely project-specific (won't generalize)

### How to Write Entries

**Be specific**:

- Include code examples
- Quantify time wasted
- Name the alternative that worked

**Be honest**:

- Admit what we didn't see coming
- Explain the flawed reasoning
- Don't sugarcoat the failure

**Be helpful**:

- Make it easy for future agents to learn
- Provide clear "never do this because" statement
- Link to what worked instead

### Severity Levels

**CRITICAL**: Attempting this could cause production outage, data loss, or security breach. MUST prevent.

**HIGH**: Wastes days of work or creates significant technical debt.

**MEDIUM**: Wastes hours or creates moderate complexity.

**LOW**: Minor detour or learning experience.

---

## Review Process

**Quarterly review**:

- Check if any `REJECTED_FOR_NOW` should be reconsidered
- Update if technology/project changed
- Archive entries no longer relevant (but don't delete)

**Before proposing new approach**:

- Search this file for similar ideas
- If found, understand why it failed
- If still want to try, explain what changed

---

## Related Files

- `.ai/rework-prevention.md` — Mistakes we made (broader than just rejected ideas)
- `.ai/decisions/architecture.md` — Accepted approaches
- `.ai/engineering-memory.md` — Patterns that work

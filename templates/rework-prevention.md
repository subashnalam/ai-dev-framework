# Rework Prevention

**Purpose**: A log of mistakes, surprises, and "never again" lessons. This file prevents wasted time by documenting what NOT to do.

**Critical**: AI agents MUST read this before attempting any approach that might repeat a logged mistake.

---

## How to Use This File

### For AI Agents

**Read this when**:

- Planning any significant architectural change
- Considering alternative approaches
- Working on components with previous issues
- About to integrate third-party services

**Before implementing ANY new approach**:

1. Scan this file for related entries
2. Check if approach is flagged as "NEVER DO"
3. If similar entry exists → understand why it failed
4. If no entry → proceed but document outcome

**After encountering ANY problem that wasted >30 minutes**:

- Propose entry to COORDINATOR.md
- Do NOT write directly (except during bootstrap)

### For Humans

Review periodically. Some entries may expire as stack evolves. Mark expired entries as `RESOLVED` if issue no longer applicable.

---

## Entry Format

Each entry follows this format:

```markdown
## NEVER: [One-sentence rule]

**Added**: [YYYY-MM-DD]  
**Reported By**: [Agent or user]  
**Status**: `ACTIVE | RESOLVED | DEPRECATED`  
**Severity**: `CRITICAL | HIGH | MEDIUM | LOW`

### What Happened

[Describe the mistake or problem]

### Why It Seemed Right

[Why did we think this would work?]

### Actual Outcome

[What actually happened — be specific]

### Root Cause

[Technical reason for failure]

### Correct Approach

[What should be done instead]

### Prevention Rule

**NEVER [specific action] because [specific reason].**

**If you must [action], then [safety requirement].**

### Related Components

[List affected components or modules]

### Time Wasted

[Estimated hours lost to this mistake]

---
```

---

## CRITICAL — Never Do These

### NEVER: Deploy without testing database migrations on staging first

**Added**: 2024-02-10  
**Reported By**: Agent-Alpha  
**Status**: `ACTIVE`  
**Severity**: `CRITICAL`

#### What Happened

Deployed new feature with database migration directly to production. Migration had syntax error and broke entire production database.

#### Why It Seemed Right

Migration was "simple" (just adding a column). Tested locally and worked fine.

#### Actual Outcome

- Production down for 2 hours
- Had to rollback deployment
- Lost user data for 30 minutes
- Emergency hotfix required

#### Root Cause

Local database was SQLite, production was PostgreSQL. Syntax differences not caught in local testing.

#### Correct Approach

1. Test migration on staging with SAME database engine as production
2. Create backup before migration
3. Have rollback script ready
4. Run migration during low-traffic window

#### Prevention Rule

**NEVER run production migrations without staging verification because database engines have subtle differences.**

**If you must run migration, then**:

- [ ] Tested on staging with same DB engine
- [ ] Backup created
- [ ] Rollback script ready
- [ ] Scheduled during maintenance window

#### Related Components

- Database layer
- Deployment pipeline

#### Time Wasted

~10 hours (2 hours downtime + 8 hours firefighting and hotfix)

---

### NEVER: Store sensitive tokens in localStorage

**Added**: 2024-01-15  
**Reported By**: User (security audit)  
**Status**: `ACTIVE`  
**Severity**: `CRITICAL`

#### What Happened

Stored JWT refresh tokens in localStorage. Security audit flagged as critical XSS vulnerability.

#### Why It Seemed Right

Common pattern seen in tutorials. Easy to access from any component.

#### Actual Outcome

- Failed security audit
- Had to refactor entire auth system
- 3 days of rework

#### Root Cause

localStorage is accessible to any JavaScript running on the page, including injected scripts. XSS attack could steal tokens.

#### Correct Approach

- **Access tokens**: Short-lived (15 min), can be in memory
- **Refresh tokens**: httpOnly cookies, server-only access

#### Prevention Rule

**NEVER store authentication tokens in localStorage/sessionStorage because they are vulnerable to XSS attacks.**

**Always use httpOnly cookies for refresh tokens.**

#### Related Components

- Authentication system
- User sessions

#### Time Wasted

~24 hours

---

## HIGH — Avoid These Strongly

### NEVER: Use `any` type in TypeScript for external API responses

**Added**: 2024-02-05  
**Reported By**: Agent-Beta  
**Status**: `ACTIVE`  
**Severity**: `HIGH`

#### What Happened

Used `any` type for third-party API responses "temporarily". API changed response format weeks later. No type errors caught. Runtime crashes in production.

#### Why It Seemed Right

API had complex nested structure. Defining types seemed tedious. Planned to "fix later."

#### Actual Outcome

- Production crashes when API format changed
- No compile-time detection
- Users reported bugs before we caught it
- Spent 4 hours debugging runtime errors

#### Root Cause

TypeScript `any` disables all type checking. API contract changes became runtime surprises.

#### Correct Approach

1. Define proper types/interfaces for all API responses
2. Use validation library (Zod, Yup) to validate at runtime
3. If API is complex, use code generation from OpenAPI schema

#### Prevention Rule

**NEVER use `any` for external data because external systems change without warning.**

**Always define explicit types AND runtime validation for external data.**

#### Related Components

- API integration layer
- All external service calls

#### Time Wasted

~5 hours (initial typing would have been 30 min)

---

### NEVER: Assume environment variables are available in client-side code

**Added**: 2024-01-20  
**Reported By**: Agent-Alpha  
**Status**: `ACTIVE`  
**Severity**: `HIGH`

#### What Happened

Used `process.env.SECRET_KEY` in client-side React component. Worked in dev, failed in production. Secret was also exposed in bundled JavaScript.

#### Why It Seemed Right

Worked locally. Didn't understand build-time vs runtime variable access.

#### Actual Outcome

- Production build failed (variable undefined)
- Nearly leaked API secret to client bundle
- Had to refactor to server-side API route

#### Root Cause

Client-side code cannot access all environment variables. Build tools only include variables with specific prefix (e.g., `NEXT_PUBLIC_`).

#### Correct Approach

- **Client-side**: Only use `NEXT_PUBLIC_*` or similar prefixed variables
- **Server-side**: Use any environment variable
- **Secrets**: NEVER expose to client, always use server-side API routes

#### Prevention Rule

**NEVER access environment variables directly in client code because most are server-only.**

**If you need env var on client, it must be public-prefixed and NOT a secret.**

#### Related Components

- All client-side components
- Build configuration

#### Time Wasted

~3 hours

---

## MEDIUM — Learn From These

### NEVER: Delete old migration files "to clean up"

**Added**: 2024-01-28  
**Reported By**: Agent-Beta  
**Status**: `ACTIVE`  
**Severity**: `MEDIUM`

#### What Happened

Deleted old migration files that "weren't needed anymore." New developer set up local environment. Migrations failed. Database schema incomplete.

#### Why It Seemed Right

Migrations already applied. Seemed safe to remove old files for "cleaner" codebase.

#### Actual Outcome

- New environment setup failed
- Had to restore migration files from git history
- New developer blocked for 2 hours

#### Root Cause

Migration history is not just about current DB state. It's needed for:

- Fresh database setup
- Understanding schema evolution
- Rollback scenarios

#### Correct Approach

**Never delete migration files.** If old migrations are painful:

- Squash all migrations into one baseline (documented process)
- Archive old migrations separately
- But never just delete

#### Prevention Rule

**NEVER delete migration files because they are needed for fresh database setup.**

**If migration history is too long, create a squash migration with documented process.**

#### Related Components

- Database migrations

#### Time Wasted

~2 hours

---

### NEVER: Install dependencies without checking bundle size first

**Added**: 2024-02-01  
**Reported By**: Agent-Alpha  
**Status**: `ACTIVE`  
**Severity**: `MEDIUM`

#### What Happened

Installed `moment.js` for date formatting. Bundle size jumped 67KB (gzipped). Lighthouse performance score dropped.

#### Why It Seemed Right

Common library, easy to use, lots of features.

#### Actual Outcome

- Bundle size increased significantly
- Page load time increased
- User experience degraded
- Had to refactor to `date-fns` with tree-shaking

#### Root Cause

Some libraries are large and not tree-shakeable. Better alternatives exist.

#### Correct Approach

Before installing dependencies:

1. Check bundle size on bundlephobia.com
2. Look for smaller alternatives
3. Check if functionality can be built with existing dependencies

For dates specifically: use `date-fns` or `dayjs`, not `moment`.

#### Prevention Rule

**NEVER install large dependencies without checking bundle size impact because performance affects user experience.**

**Always check bundlephobia.com before adding dependencies.**

#### Related Components

- All frontend dependencies

#### Time Wasted

~4 hours (refactoring)

---

## LOW — Good to Know

### NEVER: Rely on setTimeout for critical timing

**Added**: 2024-01-25  
**Reported By**: Agent-Beta  
**Status**: `ACTIVE`  
**Severity**: `LOW`

#### What Happened

Used `setTimeout(callback, 1000)` to wait for animation to complete before executing logic. On slow devices, animation took longer. Logic executed mid-animation, causing visual glitch.

#### Why It Seemed Right

Animation was defined as 1 second in CSS. Seemed safe to wait 1 second.

#### Actual Outcome

- Visual glitches on slower devices
- Some users reported weird behavior
- Inconsistent experience

#### Root Cause

JavaScript timers are not guaranteed. Browser can delay execution if thread is busy. Devices have different performance characteristics.

#### Correct Approach

- Use animation event listeners (`transitionend`, `animationend`)
- Or use CSS-in-JS where timing is programmatic
- Or remove dependency on timing entirely

#### Prevention Rule

**NEVER rely on setTimeout for critical logic because timing is not guaranteed.**

**Use event listeners for animation completion instead.**

#### Related Components

- UI animations

#### Time Wasted

~1 hour

---

## RESOLVED — No Longer Applicable

### RESOLVED: NEVER use X library for authentication

**Added**: 2023-11-10  
**Resolved**: 2024-01-15  
**Status**: `RESOLVED`  
**Severity**: `HIGH (was)`

[Entry kept for historical context but no longer applies after migration to new auth system]

---

## Template for New Entry

Use this when proposing new rework prevention entry:

```markdown
---

## NEVER: [One-sentence rule]
**Added**: [YYYY-MM-DD]  
**Reported By**: [Agent or user]  
**Status**: `ACTIVE`  
**Severity**: `CRITICAL | HIGH | MEDIUM | LOW`

### What Happened
[Describe the problem]

### Why It Seemed Right
[Why did this seem like a good idea?]

### Actual Outcome
[What actually happened]

### Root Cause
[Technical explanation]

### Correct Approach
[What to do instead]

### Prevention Rule
**NEVER [action] because [reason].**

**If you must [action], then [safety requirement].**

### Related Components
[List components/modules affected]

### Time Wasted
[Hours lost]

---
```

---

## Severity Definitions

**CRITICAL**: Could cause production outage, data loss, or security breach. MUST be checked before related work.

**HIGH**: Causes significant rework (>4 hours) or bad user experience. SHOULD be checked before related work.

**MEDIUM**: Causes moderate rework (1-4 hours) or minor issues. GOOD to check.

**LOW**: Minor inconvenience or learning opportunity. NICE to know.

---

## Maintenance

### Reviewing Entries

**Quarterly Review**:

- Check if entries still apply
- Mark expired entries as `RESOLVED`
- Update severity if impact changed
- Add new learnings from recent issues

### Archiving

**Keep**:

- All ACTIVE and DEPRECATED entries
- Recent RESOLVED entries (last 6 months)

**Archive** (move to separate file):

- RESOLVED entries older than 6 months
- Move to `.ai/archives/rework-prevention-[YEAR].md`

**Never delete**. These are valuable historical lessons.

---

## Related Files

- `.ai/decisions/rejected-ideas.md` — Approaches we tried and discarded
- `.ai/engineering-memory.md` — Patterns that DO work
- `.ai/SESSION-LOG.md` — Session history with issues encountered

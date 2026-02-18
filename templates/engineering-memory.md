# Engineering Memory

**Purpose**: Accumulated wisdom about HOW to build safely in this project. This is the knowledge base of patterns, gotchas, and stack-specific insights.

**Status Model**: Each entry has status `ACTIVE | DEPRECATED | SUPERSEDED`

---

## How to Use This File

### For AI Agents

**Read this during load sequence** after PROJECT.md, before starting work.

**Focus on**:

- Patterns relevant to current task
- Known fragile areas
- Stack-specific gotchas

**Add to this file**:

- Via proposals in COORDINATOR.md only
- Never write directly (except bootstrap)

### For Humans

This is living documentation. Review periodically to ensure it stays accurate as project evolves.

---

## Stack-Specific Patterns

### [Framework/Library Name — e.g., "Next.js"]

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

#### Pattern: [Pattern Name]

**Context**: [When does this apply?]

[Detailed explanation]

**Example**:

```[language]
// Good
[code example]

// Bad
[anti-pattern example]
```

**Impact if ignored**: [What breaks?]

**Reference**: [Link to docs if applicable]

---

#### Gotcha: [Issue Name]

**What happens**: [Description of the problem]

**Why it happens**: [Root cause]

**How to avoid**:
[Prevention strategy]

**If you hit this**:
[How to fix]

---

### [Another Framework/Library]

[Same structure as above]

---

## Established Patterns

### Authentication Flow

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`  
**Applies to**: All auth-related features

[Description of how auth is handled in this project]

**Implementation**:

```[language]
[Code example]
```

**Do NOT**:

- [Anti-pattern 1]
- [Anti-pattern 2]

**Always**:

- [Required practice 1]
- [Required practice 2]

---

### Data Validation

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**Client-side**: [How we validate on client]

**Server-side**: [How we validate on server - this is source of truth]

**Validation Library**: [Library name and why]

**Pattern**:

```[language]
[Example validator]
```

**Never**:

- Trust client-side validation alone
- [Other rule]

---

### Error Handling

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**Strategy**: [How errors are handled]

**User-facing errors**:

```[language]
[Example]
```

**System errors**:

```[language]
[Example]
```

**Logging**: [Where errors are logged]

---

### State Management

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**Global State**: [How managed — Redux, Context, Zustand, etc.]

**Local State**: [Component state strategy]

**Server State**: [How API data is cached — React Query, SWR, etc.]

**Pattern**:

```[language]
[Example]
```

---

## Fragile Areas

### Component: [Component Name]

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`  
**Fragility Level**: `HIGH | MEDIUM | LOW`

**Why it's fragile**: [Root cause of fragility]

**Known issues**:

- [Issue 1]
- [Issue 2]

**How to work with it**:

- [Guideline 1]
- [Guideline 2]

**If you break it**:
[Recovery steps]

**Future plan**: [Planned refactor or "accepted as-is"]

---

### Module: [Module Name]

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`  
**Fragility Level**: `HIGH | MEDIUM | LOW`

[Same structure as component fragility]

---

## Performance Patterns

### Database Queries

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**Query Optimization**:

- [Rule 1 — e.g., "Always use indexes on foreign keys"]
- [Rule 2 — e.g., "Limit query results to max 100"]

**N+1 Prevention**:

```[language]
// Bad - N+1 query
[anti-pattern]

// Good - single query with join
[correct pattern]
```

**Caching Strategy**: [How queries are cached]

---

### API Response Times

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**Target**: [Response time goal, e.g., "<200ms for 95th percentile"]

**Optimization techniques**:

1. [Technique 1]
2. [Technique 2]

**Monitoring**: [How performance is tracked]

---

## Security Patterns

### Input Sanitization

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**All user inputs must**:

- [Requirement 1 — e.g., "Be validated against schema"]
- [Requirement 2 — e.g., "Be sanitized to prevent SQL injection"]
- [Requirement 3 — e.g., "Be escaped before rendering"]

**Pattern**:

```[language]
[Sanitization example]
```

**Libraries used**: [List]

---

### Authentication & Authorization

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**Authentication**: [How users prove identity]

**Authorization**: [How permissions are checked]

**Token management**:

- Access tokens: [Lifetime and storage]
- Refresh tokens: [Lifetime and storage]

**Protected route pattern**:

```[language]
[Example middleware or HOC]
```

---

### Secrets Management

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**Never**:

- Commit secrets to git
- [Other rule]

**Always**:

- Use environment variables
- [Other rule]

**Rotation policy**: [How often secrets are rotated, if applicable]

---

## Testing Patterns

### Unit Tests

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**Framework**: [Jest, Vitest, etc.]

**Coverage target**: [Percentage or "no target"]

**Pattern**:

```[language]
[Example test]
```

**What to test**:

- [Category 1 — e.g., "All business logic functions"]
- [Category 2 — e.g., "All validators"]

**What NOT to test**:

- [Category 1 — e.g., "Third-party library internals"]
- [Category 2]

---

### Integration Tests

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**Framework**: [Testing library]

**Pattern**:

```[language]
[Example integration test]
```

**Test Database**: [Strategy — separate DB, mocks, etc.]

---

## Deployment Patterns

### Environment Variables

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**Required in all environments**:

- `[VAR_1]` — [Purpose]
- `[VAR_2]` — [Purpose]

**Development only**:

- `[VAR_3]` — [Purpose]

**Production only**:

- `[VAR_4]` — [Purpose]

**How they're managed**: [Vercel, .env files, secret manager, etc.]

---

### Database Migrations

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**Migration tool**: [Prisma, TypeORM, raw SQL, etc.]

**Pattern**:

1. [Step 1 — e.g., "Create migration file"]
2. [Step 2 — e.g., "Test on staging"]
3. [Step 3 — e.g., "Run on production"]

**Rollback strategy**: [How to undo migrations]

**Never**:

- Run migrations manually on production
- [Other rule]

---

## Code Style & Organization

### File Naming

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

- Components: `[PascalCase.tsx]`
- Utilities: `[camelCase.ts]`
- Constants: `[UPPER_CASE.ts]`
- [Other conventions]

---

### Import Organization

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**Order**:

1. [External libraries first]
2. [Internal absolute imports]
3. [Relative imports]
4. [Types]
5. [Styles]

**Example**:

```[language]
import React from 'react';
import { Button } from '@/components';
import { localUtil } from './utils';
import type { User } from './types';
import styles from './Component.module.css';
```

---

### Comment Strategy

**Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE`

**When to comment**:

- Non-obvious business logic
- Complex algorithms
- Gotchas or workarounds
- TODOs with context

**When NOT to comment**:

- Obvious code
- Redundant descriptions

**Format**:

```[language]
// Good comment - explains WHY
// We use setTimeout here because [technical reason]

// Bad comment - explains WHAT (code already shows WHAT)
// This sets the user name
```

---

## Deprecated Patterns

### Pattern: [Old Pattern Name]

**Added**: [YYYY-MM-DD]  
**Deprecated**: [YYYY-MM-DD]  
**Status**: `DEPRECATED`  
**Reason**: [Why this is no longer used]

**If you see this pattern in code**:
[What to do — refactor, leave as-is, flag for future work]

**Superseded by**: [Link to new pattern or decision]

---

## Maintenance Guidelines

### Adding New Entries

**Must**:

- Follow template format
- Include timestamp
- Set status
- Be specific (examples, not vague rules)

**Should**:

- Link to related decisions in `.ai/decisions/`
- Include code examples
- Explain impact of ignoring

**Should NOT**:

- Add trivial information
- Duplicate PROJECT.md content
- Be vague or abstract

### Updating Entries

**When to update**:

- Pattern evolves
- New gotcha discovered for existing pattern
- Better example found

**How to update**:

- Do NOT delete old content
- Add new section with date
- Mark old section as `DEPRECATED` if applicable
- Reference what superseded it

### Deprecating Entries

**When to deprecate**:

- Pattern no longer valid
- Stack upgraded and pattern irrelevant
- Better approach found

**How to deprecate**:

- Set status to `DEPRECATED`
- Add `deprecated_date`
- Add `deprecated_reason`
- Link to replacement if applicable
- **Do NOT delete** — keep for historical context

---

## Quick Reference

**For agents**: Read this file after PROJECT.md, focus on sections relevant to your task.

**For users**: Review quarterly, ensure accuracy, deprecate outdated patterns.

**Related files**:

- `.ai/decisions/design-patterns.md` — WHY we chose patterns
- `.ai/rework-prevention.md` — Mistakes we made
- `.ai/components/*.md` — Component-specific memory

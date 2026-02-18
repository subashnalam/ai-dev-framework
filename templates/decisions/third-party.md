# Third-Party Dependencies

**Purpose**: Document decisions about which external libraries, services, and tools we use and WHY.

**Scope**: NPM packages, APIs, SaaS services, development tools.

⚠️ **IMPORTANT**: Before adding ANY new dependency, check if a decision already exists here. If not, create one.

---

## Decision: [Library/Service Name]

**Date Added**: [YYYY-MM-DD]  
**Status**: `ACTIVE | DEPRECATED | REMOVED`  
**Category**: [UI | State Management | Testing | API | Auth | Database | DevTools | etc.]  
**Version**: [version number or range]

### Purpose

[What problem does this solve? Why do we need it?]

### Alternatives Considered

#### Option A: [Library/Approach 1]

**Pros**:

- [Benefit 1]
- [Benefit 2]

**Cons**:

- [Drawback 1]
- [Drawback 2]

**Why not chosen**: [Reason]

---

#### Option B: [Library/Approach 2]

[Same structure]

---

#### Option C: Build in-house

**Pros**:

- Full control
- No external dependencies

**Cons**:

- Development time
- Maintenance burden
- Likely to reinvent wheel

**Why not chosen**: [Reason]

---

### Why We Chose This

**Primary reasons**:

- [Reason 1]
- [Reason 2]
- [Reason 3]

**Key features used**:

- [Feature 1]
- [Feature 2]

### Bundle Impact

**Size**: [XX KB gzipped]  
**Tree-shakeable**: `YES | NO | PARTIAL`  
**Impact on bundle**: [Overall percentage or "minimal" | "moderate" | "significant"]

**Justification** (if large):
[Why the size is acceptable given the value provided]

### Dependencies

**Peer dependencies**: [List]  
**Sub-dependencies count**: [Number of transitive dependencies]  
**Dependency tree health**: [Any known vulnerable or abandoned sub-deps?]

### Maintenance & Support

**Last release**: [YYYY-MM-DD]  
**Release frequency**: [Active | Stable | Stagnant]  
**GitHub stars**: [Number — rough popularity indicator]  
**Open issues**: [Number — indicator of project health]  
**License**: [MIT | Apache | etc.]

**Maintenance risk**: `LOW | MEDIUM | HIGH`  
[Explanation of risk assessment]

### Security Considerations

**Known vulnerabilities**: [Check npm audit or CVE database]  
**Security track record**: [Any past major issues?]  
**Updates required**: [How often do we need to update for security?]

### Breaking Change Policy

**Semver compliance**: `YES | NO | PARTIAL`  
**Breaking change frequency**: [Rare | Occasional | Frequent]  
**Upgrade difficulty**: `EASY | MODERATE | HARD`

**Last major version upgrade**: [YYYY-MM-DD — from vX to vY]  
**Effort required**: [Hours/days and what broke]

### Migration Strategy

**If we need to remove this**:

1. [Step 1]
2. [Step 2]
3. [Step 3]

**Estimated effort**: [Time to replace]  
**Replacement options**: [Potential alternatives]

### Usage Guidelines

**Where used**: [List key files/components]

**Usage pattern**:

```[language]
[Example of how we use this library]
```

**Do NOT**:

- [Anti-pattern 1]
- [Anti-pattern 2]

### Review Date

**Next review**: [YYYY-MM-DD or "Annually"]  
**Review triggers**:

- Major version release
- Security vulnerability
- Better alternative emerges

---

## Decision: [Another Library]

[Same structure]

---

## Common Dependency Categories

### Frontend UI

- Component libraries (Material-UI, Chakra, etc.)
- Icon libraries
- Animation libraries
- Form libraries

### State Management

- Global state (Redux, Zustand, Jotai)
- Server state (React Query, SWR)
- Form state (React Hook Form, Formik)

### Development Tools

- Build tools
- Linters
- Formatters
- Testing frameworks

### Backend Services

- Authentication providers
- Payment processors
- Email services
- Analytics

---

## Example Entry

## Decision: React Query (TanStack Query)

**Date Added**: 2024-02-01  
**Status**: `ACTIVE`  
**Category**: State Management (Server State)  
**Version**: `^5.0.0`

### Purpose

Manage server state (API data) with automatic caching, background refetching, and synchronization across components. Eliminates boilerplate for loading/error states.

### Alternatives Considered

#### Option A: Redux + RTK Query

**Pros**:

- All-in-one state solution
- Strong typing
- DevTools

**Cons**:

- Requires using Redux for everything
- More boilerplate
- Heavier bundle (+50KB vs React Query)

**Why not chosen**: Not using Redux for client state, don't need full Redux ecosystem.

---

#### Option B: SWR

**Pros**:

- Lightweight (~11KB)
- Simple API
- Vercel-backed

**Cons**:

- Less feature-rich
- Weaker TypeScript support
- Smaller community

**Why not chosen**: React Query has better TypeScript DX and more features we need (mutations, optimistic updates).

---

#### Option C: Build custom hooks

**Pros**:

- Full control
- No dependencies

**Cons**:

- Would reinvent React Query
- Complex caching logic
- Weeks of development

**Why not chosen**: React Query is battle-tested, actively maintained, and does exactly what we need.

---

### Why We Chose This

**Primary reasons**:

- Best-in-class TypeScript support
- Automatic background refetching keeps data fresh
- Built-in devtools for debugging queries
- Optimistic updates for better UX
- Large, active community

**Key features used**:

- Automatic caching with configurable stale times
- Query invalidation for real-time updates
- Suspense integration
- Optimistic updates for mutations

### Bundle Impact

**Size**: 42 KB gzipped  
**Tree-shakeable**: YES (partially)  
**Impact on bundle**: ~8% of total bundle

**Justification**:
Size is acceptable given the complexity it replaces. Eliminates hundreds of lines of custom fetching/caching logic.

### Dependencies

**Peer dependencies**: React 18+  
**Sub-dependencies count**: 0 (no transitive dependencies!)  
**Dependency tree health**: Excellent, zero sub-deps reduces risk

### Maintenance & Support

**Last release**: 2024-01-15  
**Release frequency**: Active (multiple releases per month)  
**GitHub stars**: ~38K  
**Open issues**: ~150 (well-triaged)  
**License**: MIT

**Maintenance risk**: LOW  
Active development by TanStack team (creators of React Table), large community, strong track record.

### Security Considerations

**Known vulnerabilities**: None  
**Security track record**: No major issues  
**Updates required**: Infrequent (stable API)

### Breaking Change Policy

**Semver compliance**: YES  
**Breaking change frequency**: Rare (v4 → v5 after 2+ years)  
**Upgrade difficulty**: MODERATE

**Last major version upgrade**: 2024-02-01 (v4 → v5)  
**Effort required**: 4 hours (mostly type updates, renamed hooks)

### Migration Strategy

**If we need to remove this**:

1. Implement custom useQuery hooks with fetch + useState
2. Add caching layer (local or Redis)
3. Reimplement background refetching logic
4. Handle loading/error states manually everywhere

**Estimated effort**: 2-3 weeks  
**Replacement options**: SWR, Apollo Client (if moving to GraphQL), custom solution

### Usage Guidelines

**Where used**: All API data fetching (see `/hooks/queries/` directory)

**Usage pattern**:

```typescript
// Define query hook
export function useUsers() {
  return useQuery({
    queryKey: ['users'],
    queryFn: fetchUsers,
    staleTime: 5 * 60 * 1000, // Consider fresh for 5min
  });
}

// Use in component
function UserList() {
  const { data, isLoading, error } = useUsers();

  if (isLoading) return <Loading />;
  if (error) return <Error error={error} />;
  return <List items={data} />;
}
```

**Do NOT**:

- Fetch in useEffect (use React Query instead)
- Manually manage loading states for server data
- Use React Query for client-only state (use useState/Context)

### Review Date

**Next review**: 2025-02-01 (annual)  
**Review triggers**:

- React Query v6 released
- Major security vulnerability
- Team decides to switch to GraphQL (would use Apollo instead)

---

## Decision: Zod

**Date Added**: 2024-01-20  
**Status**: `ACTIVE`  
**Category**: Validation / Type Safety  
**Version**: `^3.22.0`

### Purpose

Runtime validation + TypeScript types from single schema definition. Ensures external data (API, forms) matches expected shape.

### Alternatives Considered

#### Yup

**Pros**: Popular, good docs  
**Cons**: Weaker TS integration, larger bundle  
**Why not chosen**: Zod's TS-first design better for our needs

#### Joi

**Pros**: Feature-rich  
**Cons**: Huge bundle (200KB+), Node-focused  
**Why not chosen**: Too heavy for frontend

#### Manual validation

**Cons**: Repetitive, no type inference  
**Why not chosen**: Zod provides both validation + types

### Why We Chose This

**Primary reasons**:

- TypeScript-first design (infer types from schemas)
- Lightweight (8KB gzipped)
- Excellent error messages
- Composable schemas

**Key features used**:

- Schema validation for API responses
- Form validation
- Type inference
- Custom validators

### Bundle Impact

**Size**: 8 KB gzipped  
**Tree-shakeable**: YES  
**Impact on bundle**: ~2% (minimal)

### Maintenance & Support

**Last release**: 2024-01-10  
**Release frequency**: Active  
**GitHub stars**: ~28K  
**Maintenance risk**: LOW

### Usage Guidelines

```typescript
const schema = z.object({
  email: z.string().email(),
  age: z.number().int().positive(),
});

// Type inference
type User = z.infer<typeof schema>; // { email: string; age: number }

// Validation
const result = schema.safeParse(data);
if (!result.success) {
  console.error(result.error);
}
```

**Do NOT**:

- Use for complex business logic validation (keep in domain layer)
- Skip validation thinking TypeScript is enough (types erased at runtime)

**Next review**: 2025-01-20

---

## Deprecated Dependencies

### Dependency: axios

**Date Added**: 2023-08-01  
**Date Removed**: 2024-01-05  
**Status**: `REMOVED`  
**Replaced By**: Native fetch + React Query

**Why deprecated**:

- Redundant with React Query (handles requests)
- Bundle overhead unnecessary
- Native fetch is now good enough

**Migration**: All axios calls replaced with fetch in React Query functions. Took 2 hours.

---

## Review Process

### Annual Dependency Audit

**When**: Every January  
**What to check**:

- [ ] All dependencies still needed?
- [ ] Any major version updates available?
- [ ] Any security vulnerabilities?
- [ ] Bundle sizes still acceptable?
- [ ] Better alternatives emerged?

### Adding New Dependencies

**Before adding, ask**:

1. Can we solve this with existing dependencies?
2. Can we build this easily in-house?
3. Is the bundle impact justified?
4. Is the library actively maintained?
5. Are there security concerns?

**Required**:

- [ ] Document decision in this file
- [ ] Get approval if large (>20KB) or critical (auth, security)
- [ ] Check npm audit for vulnerabilities

---

## Related Files

- `.ai/PROJECT.md` — Stack overview
- `.ai/decisions/performance.md` — Bundle size decisions
- `.ai/decisions/security.md` — Security-related dependencies

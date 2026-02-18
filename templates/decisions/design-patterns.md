# Design Pattern Decisions

**Purpose**: Document decisions about specific design patterns, code organization, and implementation approaches.

**Scope**: Reusable patterns across the codebase. More tactical than architecture.md, less critical than security.md.

---

## Decision: [Pattern Name]

**Date**: [YYYY-MM-DD]  
**Status**: `ACTIVE | SUPERSEDED | DEPRECATED`  
**Proposed By**: [Agent or user]  
**Approved By**: [User or lead agent]  
**Applies To**: [Which parts of codebase — e.g., "All UI components", "Backend services"]

### Context

[What problem does this pattern solve?]

Example: "Need consistent way to handle async data fetching across all components to avoid loading state inconsistencies."

### Pattern Description

**Intent**: [What is this pattern meant to achieve?]

**Structure**:

```[language]
[Code example showing the pattern]
```

**Participants**:

- [Component/Class 1]: [Its role in the pattern]
- [Component/Class 2]: [Its role in the pattern]

### Why This Pattern

**Advantages**:

- [Benefit 1]
- [Benefit 2]
- [Benefit 3]

**Disadvantages**:

- [Tradeoff 1]
- [Tradeoff 2]

**Alternatives considered**:

- [Alternative 1]: Rejected because [reason]
- [Alternative 2]: Rejected because [reason]

### Implementation Guidelines

**When to use**:

- [Scenario 1]
- [Scenario 2]

**When NOT to use**:

- [Scenario 1]
- [Scenario 2]

**Example implementation**:

```[language]
[Full working example]
```

**Anti-patterns to avoid**:

```[language]
// Bad - don't do this
[Bad example]

// Good - do this instead
[Good example]
```

### Related Patterns

- [Pattern 1]: [How it relates]
- [Pattern 2]: [How it relates]

### References

- [External link to pattern definition if applicable]
- [Related documentation]

---

## Decision: [Another Pattern]

[Same structure]

---

## Common Pattern Types to Document

### Code Organization

- **File structure patterns**
- **Module boundaries**
- **Import/export conventions**
- **Naming conventions**

### Component Patterns

- **Container/Presentational split**
- **Compound components**
- **Render props vs HOC vs hooks**
- **Controlled vs uncontrolled components**

### Data Management

- **Repository pattern**
- **DTO (Data Transfer Object) usage**
- **Data normalization approach**
- **Caching patterns**

### Error Handling

- **Error boundary patterns**
- **Try/catch conventions**
- **Error reporting patterns**
- **User error messaging**

### Async Operations

- **Promise handling patterns**
- **Loading state management**
- **Race condition prevention**
- **Retry logic**

### Testing Patterns

- **Test file organization**
- **Mock/stub strategies**
- **Test data factories**
- **Assertion patterns**

---

## Example Entry

## Decision: React Query for Server State

**Date**: 2024-02-01  
**Status**: `ACTIVE`  
**Proposed By**: Agent-Alpha  
**Approved By**: User  
**Applies To**: All API data fetching

### Context

Project has many components fetching data from API. No consistent pattern led to:

- Duplicate loading states
- Inconsistent error handling
- No caching strategy
- Race conditions

### Pattern Description

**Intent**: Standardize all server state management with automatic caching, refetching, and synchronization.

**Structure**:

```typescript
// Custom hook pattern
function useUserData(userId: string) {
  return useQuery({
    queryKey: ['user', userId],
    queryFn: () => fetchUser(userId),
    staleTime: 5 * 60 * 1000, // 5 minutes
  });
}

// Usage in component
function UserProfile({ userId }: Props) {
  const { data, isLoading, error } = useUserData(userId);

  if (isLoading) return <Loading />;
  if (error) return <Error error={error} />;
  return <ProfileView user={data} />;
}
```

**Participants**:

- **Custom hook**: Encapsulates query logic
- **React Query**: Manages caching and state
- **Component**: Consumes data via hook

### Why This Pattern

**Advantages**:

- Automatic caching and deduplication
- Built-in loading and error states
- Background refetching
- Optimistic updates support
- DevTools for debugging

**Disadvantages**:

- New dependency (+42KB)
- Learning curve for team
- Requires setup boilerplate

**Alternatives considered**:

- **SWR**: Similar but React Query has better TypeScript support
- **RTK Query**: Too coupled to Redux (not using Redux)
- **Custom solution**: Would reinvent React Query features

### Implementation Guidelines

**When to use**:

- Any data fetched from API
- Any data that needs caching
- Any async server operations (not just GET)

**When NOT to use**:

- Component-local state
- Form state (use React Hook Form instead)
- Global app settings (use Context)

**Example implementation**:

```typescript
// Define queries in separate hooks file
// src/hooks/queries/useUsers.ts
export function useUsers() {
  return useQuery({
    queryKey: ["users"],
    queryFn: fetchUsers,
  });
}

export function useUser(id: string) {
  return useQuery({
    queryKey: ["user", id],
    queryFn: () => fetchUser(id),
    enabled: !!id, // Only run if ID exists
  });
}

// Mutations for updates
export function useUpdateUser() {
  const queryClient = useQueryClient();

  return useMutation({
    mutationFn: updateUser,
    onSuccess: (data) => {
      // Invalidate and refetch
      queryClient.invalidateQueries({ queryKey: ["users"] });
      queryClient.setQueryData(["user", data.id], data);
    },
  });
}
```

**Anti-patterns to avoid**:

```typescript
// Bad - fetching in useEffect
useEffect(() => {
  fetchUsers().then(setUsers);
}, []);

// Good - use React Query
const { data: users } = useUsers();
```

### Related Patterns

- **Custom hooks pattern**: All queries wrapped in custom hooks
- **Error boundary pattern**: Catches query errors at app level

### References

- [React Query docs](https://tanstack.com/query)
- Decision reference: architecture.md (State Management)

---

## Deprecated Patterns

### Pattern: Manual fetch in useEffect

**Date**: 2023-12-01  
**Deprecated**: 2024-02-01  
**Status**: `DEPRECATED`  
**Superseded By**: React Query pattern (above)

**Why deprecated**:
Led to inconsistent loading states, no caching, race conditions.

**If found in code**:
Refactor to React Query on next touch. Not urgent to fix all at once.

**Migration guide**:

```typescript
// Before
useEffect(() => {
  setLoading(true);
  fetchData()
    .then(setData)
    .catch(setError)
    .finally(() => setLoading(false));
}, []);

// After
const { data, isLoading, error } = useData();
```

---

## Related Files

- `.ai/decisions/architecture.md` — High-level architectural decisions
- `.ai/engineering-memory.md` — Implementation patterns and examples
- `.ai/decisions/performance.md` — Performance-related pattern decisions

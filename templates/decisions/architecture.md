# Architectural Decisions

**Purpose**: Document all decisions about the project's core structure, organization, and high-level design.

**Scope**: System-wide decisions that affect how the entire project is built.

---

## Decision: [Architecture Pattern Choice]

**Date**: [YYYY-MM-DD]  
**Status**: `ACTIVE | SUPERSEDED | DEPRECATED`  
**Proposed By**: [Agent or user]  
**Approved By**: [User or lead agent]

### Context

[What problem were we solving? What was the situation that required this decision?]

Example: "Need to structure the application to separate concerns and enable multiple developers to work in parallel without conflicts."

### Options Considered

#### Option A: [Name]

**Pros**:

- [Benefit 1]
- [Benefit 2]

**Cons**:

- [Drawback 1]
- [Drawback 2]

**Effort**: [High | Medium | Low]

---

#### Option B: [Name]

**Pros**:

- [Benefit 1]
- [Benefit 2]

**Cons**:

- [Drawback 1]
- [Drawback 2]

**Effort**: [High | Medium | Low]

---

#### Option C: [Name]

[Same structure]

---

### Decision

[What we chose and WHY]

**We chose**: [Option X]

**Rationale**:

- [Reason 1 — why this was most important]
- [Reason 2]
- [Reason 3]

### Consequences

**Positive**:

- [Benefit we get from this decision]
- [Another benefit]

**Negative**:

- [Tradeoff we accepted]
- [Another tradeoff]

**Risks**:

- [What could go wrong with this choice]
- [Mitigation strategy for risk]

### Implementation Notes

**How to apply this decision**:
[Practical guidance for developers implementing this]

**Directory structure**:

```
project/
├── [dir1]/  # [purpose]
├── [dir2]/  # [purpose]
```

**Patterns to follow**:

- [Pattern 1]
- [Pattern 2]

**Patterns to avoid**:

- [Anti-pattern 1]
- [Anti-pattern 2]

### Review Date

**Next Review**: [YYYY-MM-DD or "Annual" or "As needed"]

**Review Trigger**: [What event would trigger reviewing this decision?]  
Example: "If team grows beyond 10 developers" or "If performance becomes bottleneck"

---

## Decision: [Another Architecture Decision]

[Same structure as above]

---

## Example Decisions to Document Here

- **Monolith vs Microservices**
- **Client-side vs Server-side rendering**
- **Database architecture** (SQL vs NoSQL, single DB vs multiple)
- **API architecture** (REST vs GraphQL vs tRPC)
- **State management architecture**
- **Authentication architecture**
- **Caching strategy**
- **Deployment architecture**
- **Multi-tenancy approach**
- **Data pipeline architecture**

---

## Superseded Decisions

### Decision: [Old Decision Name]

**Date**: [YYYY-MM-DD]  
**Superseded**: [YYYY-MM-DD]  
**Status**: `SUPERSEDED`  
**Superseded By**: [Link to new decision]

**Why it was superseded**:
[What changed? Why did we move away from this?]

**Migration path**:
[How did we transition from old to new architecture?]

**Kept for historical context** — do not delete.

---

## Related Files

- `.ai/engineering-memory.md` — How to implement these decisions
- `.ai/decisions/design-patterns.md` — Lower-level pattern choices
- `.ai/PROJECT.md` — Project constraints and context

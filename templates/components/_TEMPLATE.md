# Component: [Component Name]

**Created**: [YYYY-MM-DD]  
**Last Updated**: [YYYY-MM-DD]  
**Status**: `HEALTHY | FRAGILE | BROKEN | DEPRECATED`  
**Owner**: [Current agent or "unassigned"]

---

## Overview

### Purpose

[One-sentence description of what this component does]

### Location

[File path or directory]

### Type

[UI Component | Service | Utility | Module | API Endpoint | Database Model | etc.]

---

## Status

### Health

**Current Status**: `HEALTHY | FRAGILE | BROKEN | DEPRECATED`

**Health Indicators**:

- Tests passing: `YES | NO | PARTIAL`
- Linter clean: `YES | NO`
- Performance: `GOOD | ACCEPTABLE | POOR`
- Technical debt: `LOW | MEDIUM | HIGH`

### Last Known Good State

**Date**: [YYYY-MM-DD]  
**Git Commit**: [hash if available]

---

## Dependencies

### Depends On

[What this component requires to function]

- **Component**: `[name]` — [Why needed]
- **Service**: `[name]` — [Why needed]
- **Library**: `[name]` ([version]) — [Why needed]

### Depended On By

[What depends on this component]

- **Component**: `[name]` — [How it uses this]
- **Feature**: `[name]` — [How it uses this]

**Breaking this component will break**: [List affected features/components]

---

## Known Issues

### Active Bugs

#### Bug: [Short description]

- **Severity**: `CRITICAL | HIGH | MEDIUM | LOW`
- **Reported**: [YYYY-MM-DD]
- **Affects**: [What functionality is broken]
- **Workaround**: [If any exists]
- **Planned Fix**: [Timeline or "TBD"]
- **Tracking**: [Issue number if applicable]

---

#### Bug: [Short description]

[Same structure]

---

### Technical Debt

#### Debt: [Description]

- **Type**: [Code quality | Architecture | Performance | Security]
- **Impact**: `HIGH | MEDIUM | LOW`
- **Reason for Debt**: [Why was shortcut taken]
- **Ideal Solution**: [What should be done]
- **Priority**: [When should this be fixed]

---

### Gotchas

**Gotcha 1**: [Something that's not obvious and could trip up developers]

- **Why it's surprising**: [Explanation]
- **How to handle**: [What to do]

**Gotcha 2**: [Another surprising behavior]

- **Why it's surprising**: ...
- **How to handle**: ...

---

## Recent Changes

### [YYYY-MM-DD] — [Change description]

- **Changed By**: [Agent or user]
- **Reason**: [Why this change was made]
- **Files Modified**: `path/to/file.ext`
- **Impact**: [What this affects]
- **Tests Added**: `YES | NO`

---

### [YYYY-MM-DD] — [Change description]

[Same structure]

---

**Note**: Keep only last 10 changes. Archive older changes to SESSION-LOG.md.

---

## Architecture

### Structure

[High-level description of component architecture]

```
component/
├── [file1.ext]  # [purpose]
├── [file2.ext]  # [purpose]
└── [dir]/       # [purpose]
```

### Key Functions/Methods

#### `functionName(params)`

- **Purpose**: [What it does]
- **Inputs**: [Parameter descriptions]
- **Outputs**: [Return value]
- **Side Effects**: [Any state changes, API calls, etc.]
- **Location**: `path/to/file.ext:lineNumber`

---

#### `anotherFunction(params)`

[Same structure]

---

### Data Flow

[How data moves through this component]

```
Input → [Processing Step 1] → [Processing Step 2] → Output
```

### State Management

[How component manages state, if applicable]

- **Local State**: [What's stored locally]
- **Global State**: [What's in global/shared state]
- **Persistence**: [Is state persisted? How?]

---

## Testing

### Test Coverage

**Current Coverage**: [Percentage if known]  
**Goal**: [Target coverage]

### Test Types

- **Unit Tests**: `YES | NO` — [Test file location]
- **Integration Tests**: `YES | NO` — [Test file location]
- **E2E Tests**: `YES | NO` — [Test file location]

### Critical Test Cases

[List most important test scenarios]

1. [Test case 1 — what it verifies]
2. [Test case 2 — what it verifies]
3. [Test case 3 — what it verifies]

### Test Gaps

[What's NOT tested that should be]

- [ ] [Gap 1]
- [ ] [Gap 2]

---

## Performance

### Benchmarks

[If applicable, performance measurements]

- **Operation**: `[operation name]`
  - **Current**: [time/memory/etc.]
  - **Target**: [goal]
  - **Acceptable**: [threshold]

### Optimization Notes

[Any performance considerations]

- **Optimized for**: [Speed | Memory | Scalability]
- **Bottlenecks**: [Known performance issues]
- **Scaling Limits**: [What breaks at scale]

---

## Security

### Security Considerations

[If component handles sensitive data or auth]

- **Handles PII**: `YES | NO`
- **Requires Auth**: `YES | NO`
- **Input Validation**: `YES | NO | PARTIAL`
- **Output Sanitization**: `YES | NO | PARTIAL`

### Sensitive Operations

[List any security-critical operations]

1. [Operation 1 — what makes it sensitive]
2. [Operation 2 — what makes it sensitive]

### Audit Trail

**Last Security Review**: [YYYY-MM-DD or "Never"]  
**Findings**: [Summary or "None"]

---

## Usage

### How to Use

[Quick guide for other developers/agents]

**Basic usage**:

```[language]
[Example code]
```

**Common patterns**:

```[language]
[Example code]
```

### Configuration

[If configurable, list options]

- **Config Option 1**: [Description, default value]
- **Config Option 2**: [Description, default value]

### Environment Requirements

[Any special environment needs]

- [Requirement 1]
- [Requirement 2]

---

## Future Work

### Planned Improvements

[Enhancements planned for this component]

- [ ] [Improvement 1] — **Priority**: `HIGH | MEDIUM | LOW`
- [ ] [Improvement 2] — **Priority**: ...
- [ ] [Improvement 3] — **Priority**: ...

### Refactoring Needs

[If component needs refactoring]

**Reason for Refactor**: [Why?]  
**Scope**: [What would change]  
**Effort**: [Estimated time]  
**Risk**: `HIGH | MEDIUM | LOW`  
**Blocked By**: [Anything preventing refactor]

### Deprecation Plan

[If component is being phased out]

**Deprecation Date**: [When]  
**Replacement**: [What replaces this]  
**Migration Path**: [How to migrate]

---

## Related Documentation

### Internal

- [Related decision](/.ai/decisions/[type].md) — [Why relevant]
- [Engineering memory entry](/.ai/engineering-memory.md#section) — [Why relevant]

### External

- [External doc URL] — [Description]
- [Library docs URL] — [Description]

---

## Maintenance Notes

### Update This File When

- [ ] Significant changes made to component
- [ ] Bug discovered or fixed
- [ ] Performance characteristics change
- [ ] New dependency added
- [ ] Security issue found
- [ ] Component refactored

### Do NOT Update For

- Minor code style changes
- Comment updates
- Trivial bug fixes
- Routine maintenance

### Ownership

**Current Owner**: [Agent/team responsible]  
**Contact**: [How to reach owner if applicable]

---

## Quick Reference

**Status**: `HEALTHY | FRAGILE | BROKEN | DEPRECATED`  
**Last Updated**: [YYYY-MM-DD]  
**Depends On**: [Key dependencies]  
**Critical Gotchas**: [Most important things to know]  
**Test Coverage**: [Percentage]  
**Next Action**: [Most urgent TODO]

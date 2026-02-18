# Project: [Project Name]

**Bootstrap Status**: `COMPLETE`  
**Last Updated**: [YYYY-MM-DD HH:MM]  
**Framework Version**: `1.0.0`

---

## Overview

### Goal

[One-sentence project purpose. Example: "A collaborative task management app for remote teams with real-time sync."]

### Stack

- **Frontend**: [framework + version, e.g., "Next.js 14, React 18, TypeScript 5"]
- **Backend**: [framework + version or "N/A" if frontend-only]
- **Database**: [type + version or "N/A"]
- **Hosting**: [platform or "TBD"]
- **Key Dependencies**: [list 3-5 most critical libraries]

### Phase

`MVP | GROWTH | MAINTENANCE | SUNSET`

**Current Phase Description**:  
[What does this phase mean for development? Example: "MVP — core features only, prioritize speed over perfection, minimal testing."]

---

## Architecture

### Pattern

[Name the architectural pattern. Examples: "Three-tier MVC", "Serverless microservices", "Monolithic full-stack", "JAMstack"]

### Structure

```
project-root/
├── [directory-1]/     # [purpose]
├── [directory-2]/     # [purpose]
├── [directory-3]/     # [purpose]
└── [config-files]     # [purpose]
```

### Core Concepts

**Concept 1**: [Name]  
[What it is and why it matters. Example: "Collections — PayloadCMS abstraction for database tables. All data models defined as collections."]

**Concept 2**: [Name]  
[What it is and why it matters]

**Concept 3**: [Name]  
[What it is and why it matters]

---

## Constraints

### Non-Negotiables

These rules MUST be followed, no exceptions:

1. **[Constraint 1]**  
   [Why this is non-negotiable. Example: "All user inputs must be validated server-side — client validation is not security."]

2. **[Constraint 2]**  
   [Why this is non-negotiable]

3. **[Constraint 3]**  
   [Why this is non-negotiable]

### Strong Preferences

These should be followed unless there's compelling reason not to:

1. **[Preference 1]**  
   [Rationale. Example: "Use Tailwind classes over custom CSS — maintains consistent design system."]

2. **[Preference 2]**  
   [Rationale]

3. **[Preference 3]**  
   [Rationale]

---

## Team & Coordination

### Team Size

`SOLO | SMALL (2-3) | MEDIUM (4-10) | LARGE (10+)`

### Coordination Mode

`SINGLE_AGENT | MULTI_AGENT_ASYNC | MULTI_AGENT_SYNC`

**Explanation**:

- **SINGLE_AGENT**: One AI agent at a time, no coordination needed
- **MULTI_AGENT_ASYNC**: Multiple agents, async coordination via COORDINATOR.md
- **MULTI_AGENT_SYNC**: Multiple agents, real-time coordination required

### Communication Channels

- **Agent-to-Agent**: [COORDINATOR.md | external tool | N/A]
- **Agent-to-Human**: [SESSION.md | Slack | Discord | Email]
- **Human-to-Agent**: [Direct instruction | Issue tracker | Design docs]

---

## Development Workflow

### Definition of Done (DoD)

**For Any Code Change**:

- [ ] Code runs without errors
- [ ] No new linter/type warnings
- [ ] Follows established patterns (check engineering-memory.md)
- [ ] Does not violate constraints
- [ ] Self-reviewed for regressions

**For New Features**:

- [ ] Design approved (if UI)
- [ ] Tests added (unit + integration if applicable)
- [ ] Documentation updated (if public API)
- [ ] User-facing changes logged

**For Bug Fixes**:

- [ ] Root cause identified
- [ ] Fix tested and verified
- [ ] Rework prevention entry added (if mistake was preventable)

### Testing Strategy

**Test Coverage Goal**: [percentage or "minimal" or "comprehensive"]  
**Test Types Used**:

- [ ] Unit tests
- [ ] Integration tests
- [ ] End-to-end tests
- [ ] Manual testing only

**Test Commands**:

- Run tests: `[command]`
- Run linter: `[command]`
- Type check: `[command]`

### CI/CD

**Status**: `ACTIVE | PLANNED | NOT_IMPLEMENTED`

**Pipeline** (if implemented):

1. [Step 1, e.g., "Lint and type check"]
2. [Step 2, e.g., "Run unit tests"]
3. [Step 3, e.g., "Build production bundle"]
4. [Step 4, e.g., "Deploy to staging"]

---

## Critical Commands

| Action                 | Command            |
| ---------------------- | ------------------ |
| **Start Dev Server**   | `[command]`        |
| **Build Production**   | `[command]`        |
| **Run Tests**          | `[command]`        |
| **Lint Code**          | `[command]`        |
| **Type Check**         | `[command]`        |
| **Database Migration** | `[command or N/A]` |
| **Seed Data**          | `[command or N/A]` |

### Environment Setup

**Prerequisites**:

- [Requirement 1, e.g., "Node.js 18+"]
- [Requirement 2, e.g., "PostgreSQL 14+"]
- [Requirement 3, e.g., "API keys in .env"]

**First-time Setup**:

```bash
# [Step 1]
[command]

# [Step 2]
[command]

# [Step 3 — start dev server]
[command]
```

---

## External Dependencies

### Critical Services

[List any external APIs, services, or integrations the project depends on]

1. **[Service 1]**: [What it's used for]
   - Status: `ACTIVE | TESTING | PLANNED`
   - Docs: [URL]
   - Fallback: [What happens if unavailable?]

2. **[Service 2]**: [What it's used for]
   - Status: ...
   - Docs: ...
   - Fallback: ...

### Key Libraries

[List the 5-10 most important packages and why they were chosen]

1. **[Package 1]** ([version]): [Why we use it]
2. **[Package 2]** ([version]): [Why we use it]
3. **[Package 3]** ([version]): [Why we use it]

---

## Known Limitations

### Technical Debt

[List acknowledged technical debt — things we know aren't perfect but are acceptable for now]

1. **[Debt Item 1]**: [What's imperfect and why it's okay for now]
2. **[Debt Item 2]**: [What's imperfect and why it's okay for now]

### Scale Limits

[What breaks at scale?]

- **Current**: [Works up to X users/requests/data size]
- **Breaking Point**: [Estimated limit before major refactor needed]
- **Plan**: [What to do when we hit limits]

### Browser/Platform Support

- **Supported**: [Browsers, devices, platforms]
- **Not Supported**: [Explicitly excluded targets]
- **Testing Targets**: [What we specifically test on]

---

## Security & Compliance

### Security Requirements

- [ ] [Requirement 1, e.g., "All passwords hashed with bcrypt"]
- [ ] [Requirement 2, e.g., "JWT tokens expire after 24 hours"]
- [ ] [Requirement 3, e.g., "All API inputs validated"]

### Compliance Needs

[GDPR | HIPAA | SOC2 | None | Other]

**Details**: [If applicable, what compliance constraints affect development?]

### Secrets Management

**How secrets are stored**: [Environment variables | Vault | Secret manager]  
**Critical secrets**:

- [Secret type 1]
- [Secret type 2]
- [Secret type 3]

**Never commit**: `.env`, `.env.local`, `secrets.json`, etc.

---

## Deployment

### Environments

- **Development**: Local machine, hot reload, debug mode
- **Staging** (if exists): [URL or N/A]
- **Production**: [URL or TBD]

### Deployment Process

**Method**: `MANUAL | CI/CD | SCRIPT`

**Steps** (if manual):

1. [Step 1]
2. [Step 2]
3. [Step 3]

**Rollback Plan**:
[How to revert a bad deployment]

---

## Project History

### Created

**Date**: [YYYY-MM-DD]  
**Bootstrap Method**: `MANUAL | AUTOMATED`  
**Initial Commit**: [git hash if available]

### Major Milestones

- **[YYYY-MM-DD]**: [Milestone 1, e.g., "MVP launched"]
- **[YYYY-MM-DD]**: [Milestone 2, e.g., "Migrated to TypeScript"]
- **[YYYY-MM-DD]**: [Milestone 3]

### Last Major Refactor

**Date**: [YYYY-MM-DD or "N/A"]  
**Reason**: [Why was it needed?]  
**Scope**: [What changed?]

---

## Maintenance Notes

### This File is Immutable

**PROJECT.md should rarely change.** It represents the foundational truth about the project.

**When to update**:

- Stack version upgraded (major version)
- Architecture pattern changed
- New constraint added
- Phase transition (MVP → Growth, etc.)

**When NOT to update**:

- Adding new features (that's normal development)
- Bug fixes
- Minor dependency updates
- Code refactoring (unless architectural)

**How to update**:

1. Propose change in COORDINATOR.md
2. Get user approval
3. Update this file
4. Log change in SESSION-LOG.md
5. Consider if engineering-memory.md needs update too

### Related Files

- **Engineering Memory**: `.ai/engineering-memory.md` — patterns and gotchas
- **Decisions**: `.ai/decisions/*` — why specific choices were made
- **Session State**: `.ai/SESSION.md` — current active work
- **Rework Prevention**: `.ai/rework-prevention.md` — mistakes to never repeat

**If PROTOCOL.md conflicts with PROJECT.md → PROJECT.md wins.**

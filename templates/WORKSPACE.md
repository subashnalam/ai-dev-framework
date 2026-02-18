# Workspace — [Agent Identifier]

**Created**: [YYYY-MM-DD HH:MM]  
**Last Updated**: [YYYY-MM-DD HH:MM]  
**Status**: `ACTIVE | PAUSED | ARCHIVED`

---

## Current Task

**Objective**: [What I'm working on right now — one specific task]

**Priority**: `HIGH | MEDIUM | LOW`

**Estimated Completion**: [timestamp or "unknown"]

---

## Approach

### Plan

[How I plan to solve this task. Break down into steps if complex.]

**Steps**:

1. [Step 1]
2. [Step 2]
3. [Step 3]

**Current Step**: [Which step am I on?]

### Rationale

[Why this approach? Are there alternatives considered?]

### Risks

[What could go wrong with this approach?]

---

## Dependencies

### Components Needed

- `[component-1]` — **Claimed?** `YES | NO | PENDING`
- `[component-2]` — **Claimed?** `YES | NO | PENDING`
- `[component-3]` — **Claimed?** `YES | NO | PENDING`

**If NO or PENDING**: [What's blocking the claim?]

### External Dependencies

- [API, service, or resource 1] — **Status**: `AVAILABLE | WAITING | BLOCKED`
- [API, service, or resource 2] — **Status**: `AVAILABLE | WAITING | BLOCKED`

**If WAITING or BLOCKED**: [Why? When available?]

---

## Progress Tracker

### Completed

- [✅] [Subtask 1]
- [✅] [Subtask 2]

### In Progress

- [🔄] [Subtask 3] — [percentage or status]

### Blocked

- [🚫] [Subtask 4] — **Blocker**: [what's blocking it]

### Pending

- [ ] [Subtask 5]
- [ ] [Subtask 6]

---

## Blockers

### Blocker 1: [Short description]

- **Type**: `TECHNICAL | USER_INPUT | EXTERNAL_SERVICE | OTHER_AGENT`
- **Since**: [timestamp]
- **Impact**: `CRITICAL | HIGH | MEDIUM | LOW`
- **Workaround**: [If any exists]
- **Resolution ETA**: [If known]

### Blocker 2: [Short description]

- **Type**: ...
- **Since**: ...
- **Impact**: ...
- **Workaround**: ...
- **Resolution ETA**: ...

---

## Notes & Scratchpad

**Use this space for**:

- Quick thoughts
- Links to documentation or references
- Code snippets to try
- Questions to investigate
- Temporary reminders

### Research Notes

[Anything learned during research that doesn't belong in memory yet]

### Links

- [Resource 1]: URL
- [Resource 2]: URL

### Code Snippets

```[language]
[Temporary code to test or reference]
```

### Questions

- [ ] [Question 1 — needs answering]
- [ ] [Question 2 — needs answering]

---

## Handoff Plan

**If I get interrupted or another agent needs to take over, they should know**:

### Current State

[Where exactly am I in the work? What's half-done?]

### Next Immediate Action

[What should be done next, step by step?]

### Watch Out For

[Any gotchas, fragile areas, or things that almost went wrong?]

### Files Modified (not yet committed)

- `path/to/file1.ext`
- `path/to/file2.ext`

### Tests to Run

[What tests should be run to verify continuation of work?]

---

## Conflict Log

**Use this section if conflicts occurred with other agents or unexpected issues**

### Conflict 1: [Date/Time]

**Type**: `COMPONENT_CLAIM | CODE_MERGE | DECISION | OTHER`  
**With**: [Agent identifier or "system"]  
**Resolution**: [How was it resolved?]  
**Lesson**: [What did I learn?]

---

## Session Summary (at end of session)

**Start Time**: [HH:MM]  
**End Time**: [HH:MM]  
**Duration**: [hours]

**Accomplishments**:

- [What was completed]

**Challenges**:

- [What was difficult]

**Learnings**:

- [What was learned]

**Status**:

- `CONTINUING` — will pick up again next session
- `HANDED_OFF` — another agent taking over
- `COMPLETED` — task finished
- `ABANDONED` — task no longer relevant

---

## Usage Guidelines

### When to Create

- At start of any work session where you're working on something significant
- Before claiming components in COORDINATOR.md

### When to Update

- **Frequently** during work (this is your scratchpad)
- After completing each substep
- When encountering blockers
- Before pausing work

### When to Archive/Delete

- **Archive** (move to `.ai/archives/workspaces/`) when task completed
- **Delete** if task abandoned and no useful information
- **Keep** if paused and will resume

### Multi-Agent Interaction

**This file is ISOLATED** — other agents should NOT modify your workspace.

However, other agents MAY:

- Read your workspace to understand what you're working on
- Reference your workspace when coordinating
- Use your handoff plan if taking over your task

**You should NOT**:

- Modify another agent's workspace
- Claim components another agent has in their dependencies

### Privacy

Workspace is your private scratchpad. You can:

- Write rough notes
- Try ideas before proposing them
- Make mistakes and document them here first
- Track personal progress

**However**: If you discover something important (pattern, gotcha, decision), it should eventually move to shared memory via COORDINATOR.md proposals.

---

## Template for New Workspace

When starting new task, copy this template:

```markdown
# Workspace — [Agent Identifier]

**Created**: [YYYY-MM-DD HH:MM]  
**Last Updated**: [YYYY-MM-DD HH:MM]  
**Status**: `ACTIVE`

---

## Current Task

**Objective**: [Task description]
**Priority**: [HIGH | MEDIUM | LOW]

---

## Approach

### Plan

1. [Step 1]
2. [Step 2]

---

## Dependencies

### Components Needed

- `[component]` — **Claimed?** NO

---

## Progress Tracker

### Pending

- [ ] [Subtask 1]

---

## Blockers

[None yet]

---

## Notes & Scratchpad

[Working space]

---

## Handoff Plan

**Current State**: Just started

---
```

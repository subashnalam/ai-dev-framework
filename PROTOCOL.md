# PROTOCOL.md — File Update Rules & Triggers

## PURPOSE

This file defines **exactly when, how, and by whom** each file in the `.ai/` memory system gets updated.

**Critical principle**: Every file has a trigger, a method, an owner, and a conflict resolution rule. This prevents memory corruption and ensures multi-agent safety.

---

## FILE REGISTRY

| File                    | Trigger             | Method          | Owner                | Conflicts               |
| ----------------------- | ------------------- | --------------- | -------------------- | ----------------------- |
| `PROJECT.md`            | Bootstrap only      | Overwrite       | Bootstrap Agent      | User approval required  |
| `SESSION.md`            | Task start/end      | Targeted update | Active Agent         | Last write wins         |
| `SESSION-LOG.md`        | Session end         | Append          | Active Agent         | Merge chronologically   |
| `COORDINATOR.md`        | Agent start/stop    | Targeted update | Any Agent            | Timestamp priority      |
| `WORKSPACE.md`          | Agent session       | Overwrite       | Owning Agent         | Isolated per agent      |
| `engineering-memory.md` | Proposal approved   | Append          | Admin or Lead Agent  | Merge with review       |
| `rework-prevention.md`  | Mistake identified  | Append          | Any Agent (proposal) | Merge with review       |
| `decisions/*.md`        | Decision made       | Append          | Any Agent (proposal) | Merge with review       |
| `components/*.md`       | Component work done | Targeted update | Component Agent      | Component lock enforced |

---

## 1. PROJECT.md

### Trigger

- **Initial**: Bootstrap process completes
- **Update**: Project scope, stack, or constraints change (RARE)

### Method

OVERWRITE (bootstrap) or TARGETED FIELD UPDATE (scope changes)

### Owner

- Bootstrap agent (initial creation)
- User-approved changes only

### Format

```markdown
# Project: [name]

**Status**: `bootstrap_status: COMPLETE | IN_PROGRESS | FAILED`  
**Last Updated**: [ISO timestamp]

## Overview

- **Goal**: [one-sentence purpose]
- **Stack**: [tech stack with versions]
- **Phase**: [MVP | Growth | Maintenance]

## Architecture

[Pattern description]

## Constraints

[Non-negotiables]

## Team

- **Size**: [number]
- **Coordination**: [single-agent | multi-agent]
```

### Conflict Rule

**User approval required** for any modification.  
If conflict detected → flag in COORDINATOR.md, do not auto-merge.

---

## 2. SESSION.md

### Trigger

- **Start of new work**: Agent begins task
- **Completion of work**: Agent finishes task
- **Mid-task update**: Significant state change (blocker, decision, pivot)
- **Session end**: Agent or user concludes session

### Method

TARGETED FIELD UPDATE

Update only the relevant section:

- `current_focus` → when starting new work
- `in_progress` → when task moves forward but not complete
- `blocked_on` → when encountering blocker
- `next_step` → when task completes or pauses
- `open_decisions` → when question arises
- `last_updated` → always update timestamp

### Owner

**Active agent** (whoever is currently doing work)

### Format

```markdown
# Session State

**Last Updated**: [ISO timestamp]

## Current Focus

[ONE primary task. Not a list. One thing.]

## In Progress

- [Task 1 — [status: 60% | blocked | waiting for X]]
- [Task 2 — [status: ...]

## Blocked On

- [Blocker description]
  - **Reason**: [why]
  - **Since**: [date]
  - **Waiting for**: [user decision | other agent | external]

## Next Step

[EXACTLY what should happen next. Specific and actionable.]

## Open Decisions

- [ ] [Question 1]
- [ ] [Question 2]

## Recent Changes

- [Change 1 — date]
- [Change 2 — date]
```

### Conflict Rule

**Last write wins** with timestamp check.

If two agents update within 60 seconds of each other:

- Both updates logged to SESSION-LOG.md
- Newer timestamp takes precedence
- Losing agent notified via COORDINATOR.md

---

## 3. SESSION-LOG.md

### Trigger

- **End of every session** (regardless of outcome)

### Method

APPEND

Never overwrite. Always add new entry at top (reverse chronological).

### Owner

**Any agent** that completes a session

### Format

```markdown
---
**Session**: [YYYY-MM-DD HH:MM - HH:MM]  
**Agent**: [identifier]  
**Objective**: [what was attempted]  
**Outcome**: [completed | partial | blocked]

### Summary
[2-3 sentence summary of what happened]

### Changes Made
- [File 1 → what changed]
- [File 2 → what changed]

### Decisions Made
- [Decision 1]
- [Decision 2]

### Issues Encountered
- [Issue 1 — how resolved or still open]

### Next Session Should
[Specific guidance for next agent]

---

[Previous entries...]
```

### Conflict Rule

**Merge chronologically**.

If two agents append simultaneously:

- Both entries valid
- Sort by session end timestamp
- No data loss

---

## 4. COORDINATOR.md

### Trigger

- **Agent starts work**: Claim component
- **Agent finishes work**: Release component
- **Proposal created**: Add memory proposal
- **Blocker encountered**: Post blocker
- **Sync requested**: Update sync timestamp

### Method

TARGETED SECTION UPDATE

Sections:

- `## Active Agents` → add/remove agent entry
- `## Pending Memory Proposals` → add proposal or mark resolved
- `## Global Blockers` → add blocker or mark resolved
- `## Last Sync` → update timestamp

### Owner

**Any agent** (coordination is shared responsibility)

### Format

```markdown
# Coordinator — Multi-Agent State

**Last Sync**: [ISO timestamp]

---

## Active Agents

### Agent: [identifier-1]

- **Component**: [component name]
- **Action**: [what they are doing]
- **Claimed**: [timestamp]
- **Expected Completion**: [estimate]

### Agent: [identifier-2]

- ...

---

## Pending Memory Proposals

### Proposal ID: [unique-id]

- **Target File**: `engineering-memory.md`
- **Proposed By**: [agent-identifier]
- **Timestamp**: [timestamp]
- **Status**: `PENDING_APPROVAL | APPROVED | REJECTED`
- **Content**:
```

[Exact content to add]

```
- **Rationale**: [why this should be added]

---

## Global Blockers

### Blocker: [short-description]
- **Affects**: [component or workflow]
- **Reason**: [explanation]
- **Reported By**: [agent]
- **Since**: [timestamp]
- **Status**: `ACTIVE | RESOLVED`

---

## Sync Log

[Latest sync timestamp and participating agents]
```

### Conflict Rule

**Timestamp priority** for component claims.

If two agents claim same component:

1. Compare `claimed` timestamp
2. Earlier timestamp wins
3. Later agent must release and wait
4. Loser logs conflict in their WORKSPACE.md

---

## 5. WORKSPACE.md

### Trigger

- **Agent starts session**: Create workspace
- **Agent updates plan**: Modify workspace
- **Agent ends session**: Archive or delete workspace

### Method

OVERWRITE (each agent owns their file)

### Owner

**Individual agent** (isolated workspace per agent)

### Format

```markdown
# Workspace — [Agent Identifier]

**Created**: [timestamp]  
**Last Updated**: [timestamp]

## Current Task

[What I'm working on right now]

## Approach

[How I plan to solve it]

## Dependencies

- [Component 1 — claimed? yes/no]
- [Component 2 — claimed? yes/no]

## Blockers

- [Any personal blockers]

## Notes

[Scratchpad for thoughts, links, references]

## Handoff Plan

[What the next agent needs to know if I get interrupted]
```

### Conflict Rule

**Isolated per agent** — no conflicts possible.

Each agent has their own `WORKSPACE-[identifier].md` file.

---

## 6. engineering-memory.md

### Trigger

- **Proposal approved** in COORDINATOR.md
- **Pattern established** across multiple components
- **Stack-specific issue** discovered and resolved

### Method

APPEND

Never overwrite existing entries. Always add new entry with timestamp.

### Owner

- **Proposal**: Any agent
- **Commit**: Admin, lead agent, or user approval

### Format

````markdown
## [Entry Title]

**Added**: [YYYY-MM-DD]  
**Context**: [When does this apply?]

[Detailed explanation of pattern, gotcha, or wisdom]

**Example**:

```[language]
[code example if applicable]
```
````

**Impact**: [What breaks if this is ignored?]

---

[Previous entries...]

````

### Conflict Rule
**Merge with review**.

If two proposals target same pattern:
- Mark both as `PENDING_REVIEW`
- User or lead agent consolidates
- Final entry includes both perspectives

---

## 7. rework-prevention.md

### Trigger
- **Mistake made** that wasted significant time
- **Repeated issue** encountered (second occurrence)
- **Documented after fix** to prevent future repeats

### Method
APPEND (proposal) → MERGE (approval)

### Owner
- **Proposal**: Any agent
- **Commit**: Requires review (mistake logs need validation)

### Format
```markdown
## NEVER: [Short description of what not to do]
**Added**: [YYYY-MM-DD]
**Reported By**: [agent or user]
**Status**: `ACTIVE | RESOLVED | DEPRECATED`

### What Happened
[Describe the mistake or problem]

### Why It Seemed Right
[Why did we think this would work?]

### Actual Outcome
[What actually happened]

### Root Cause
[Why did this fail?]

### Correct Approach
[What should be done instead]

### Prevention Rule
**NEVER [specific action] because [specific reason].**

---
[Previous entries...]
````

### Conflict Rule

**Duplicates flagged** — if same mistake proposed twice, consolidate.

---

## 8. decisions/\*.md

### Trigger Files

- `architecture.md` → Core structure decisions
- `design-patterns.md` → Reusable pattern choices
- `security.md` → Auth, permissions, data protection
- `performance.md` → Optimization techniques
- `third-party.md` → Library and service choices
- `rejected-ideas.md` → Approaches we tried and discarded

### Method

APPEND (always add, never remove)

### Owner

- **Proposal**: Any agent
- **Approval**: User or lead agent reviews before commit

### Format (All Decision Files)

```markdown
## Decision: [Title]

**Date**: [YYYY-MM-DD]  
**Status**: `ACTIVE | SUPERSEDED | DEPRECATED`  
**Proposed By**: [agent]  
**Approved By**: [user/agent]

### Context

[What problem were we solving?]

### Options Considered

1. [Option A — pros/cons]
2. [Option B — pros/cons]
3. [Option C — pros/cons]

### Decision

[What we chose and why]

### Consequences

- **Positive**: [benefits]
- **Negative**: [tradeoffs]
- **Risks**: [what could go wrong]

### Implementation Notes

[How to apply this decision]

---

[Previous decisions...]
```

### Special Format for `rejected-ideas.md`

```markdown
## REJECTED: [Idea name]

**Date**: [YYYY-MM-DD]  
**Attempted By**: [agent]

### What We Tried

[Description]

### Why It Seemed Good

[Rationale]

### Why It Failed

[What went wrong]

### What We Did Instead

[Actual solution]

### Lesson Learned

[Key takeaway]

**Never attempt this again because**: [one-sentence rule]

---
```

### Conflict Rule

**Sequential append** with review.

If two agents propose decisions simultaneously:

- Both logged as proposals in COORDINATOR.md
- User reviews both
- Approves one, modifies, or merges
- Final decision includes reference to alternative considered

---

## 9. components/\*.md

### Trigger

- **Component work started**: Create file if missing
- **Component work completed**: Update relevant sections
- **Bug discovered**: Add to known issues
- **Refactor planned**: Add to future improvements

### Method

TARGETED SECTION UPDATE

Sections:

- `## Status` → current health
- `## Dependencies` → what it relies on
- `## Known Issues` → active bugs
- `## Recent Changes` → changelog
- `## Future Work` → planned improvements

### Owner

**Agent working on component** (enforced by component lock in COORDINATOR.md)

### Format

See `templates/components/_TEMPLATE.md` for full structure.

### Conflict Rule

**Component lock enforced**.

Agent MUST claim component in COORDINATOR.md before writing.  
If lock exists → CANNOT write → must wait or work elsewhere.

---

## SPECIAL RULES

### Rule 1: Draft vs. Confirmed

All memory proposals start as `status: DRAFT`.

**Draft** → written by agent, pending review  
**Confirmed** → approved by user or lead agent  
**Deprecated** → no longer valid, kept for history

### Rule 2: Timestamp Everything

Every update, every entry, every proposal → include ISO 8601 timestamp.

### Rule 3: Never Delete, Only Deprecate

If information becomes obsolete:

- Do NOT delete
- Mark `status: DEPRECATED`
- Add `deprecated_reason` and `deprecated_date`
- Reference replacement entry if applicable

### Rule 4: Atomic Updates

When updating multiple files, log the update set in COORDINATOR.md first.

Example:

```
Update Set ID: [uuid]
- SESSION.md → current_focus
- COORDINATOR.md → release component lock
- components/auth.md → known issues

If any update fails → rollback entire set
```

---

## SYNC PROTOCOL

### When to Sync

- **Every agent start**: Read COORDINATOR.md before doing anything
- **Every 30 minutes**: Check COORDINATOR.md for global blockers
- **After completing work**: Update COORDINATOR.md and SESSION.md

### How to Sync

1. Read `COORDINATOR.md` → check `Last Sync` timestamp
2. If `Last Sync` older than 30 minutes → check for conflicts
3. Update `Last Sync` timestamp
4. Proceed with work

### Conflict Detection

If `Last Sync` timestamp newer than your last read:

- **Re-read COORDINATOR.md**
- Check if your component is now claimed
- Check for new blockers affecting your work
- Adjust plan if necessary

---

## ERROR HANDLING

### Missing File

If expected file does not exist:

1. Check if bootstrap was completed
2. If bootstrap incomplete → trigger bootstrap
3. If bootstrap complete but file missing → create from template
4. Log creation event in SESSION-LOG.md

### Corrupted File

If file exists but format is invalid:

1. **Do NOT auto-fix**
2. Flag in COORDINATOR.md as `MEMORY_CORRUPTION_DETECTED`
3. Alert user
4. Provide diff of expected vs. actual format
5. Wait for user intervention

### Merge Conflict

If Git-style merge conflict detected:

1. **Do NOT auto-resolve**
2. Parse both versions
3. Present to user with:
   - Timestamp of each version
   - Agent who made each change
   - Recommendation (if clear winner exists)
4. Wait for user decision

---

## AUDIT TRAIL

Every write operation should be traceable:

- **Who**: Agent identifier
- **When**: ISO timestamp
- **What**: File and section modified
- **Why**: Trigger event
- **How**: Method used

Log audit entries to SESSION-LOG.md if significant change.

---

## FINAL CHECKLIST

Before any write operation, verify:

- [ ] Trigger condition met
- [ ] Correct method used
- [ ] Agent has ownership/permission
- [ ] No active conflicts
- [ ] Timestamp included
- [ ] Audit trail logged (if significant)

**If any checkbox is unchecked → DO NOT WRITE.**

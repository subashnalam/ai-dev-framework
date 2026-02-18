# Coordinator — Multi-Agent State

**Last Sync**: [ISO timestamp — update whenever ANY agent reads or writes this file]

---

## Active Agents

**Purpose**: Track which agents are working on which components to prevent conflicts.

### Agent: [identifier-1]

- **Component**: [component name or area]
- **Action**: [specific task — be precise]
- **Claimed**: [YYYY-MM-DD HH:MM]
- **Expected Completion**: [YYYY-MM-DD HH:MM or "unknown"]
- **Status**: `ACTIVE | PAUSED | COMPLETING`

### Agent: [identifier-2]

- **Component**: [component name]
- **Action**: [what they're doing]
- **Claimed**: [timestamp]
- **Expected Completion**: [timestamp]
- **Status**: `ACTIVE | PAUSED | COMPLETING`

**Rules**:

- Before claiming a component, check if it's already claimed here
- If claimed, do NOT touch that component — work elsewhere or wait
- Update status to `COMPLETING` when wrapping up (gives other agents heads-up)
- **Remove your entry** when done (release the lock)

---

## Pending Memory Proposals

**Purpose**: Agents propose changes to shared memory files. User or lead agent reviews and approves.

### Proposal ID: `PROP-[YYYY-MM-DD]-[001]`

- **Target File**: `engineering-memory.md` | `rework-prevention.md` | `decisions/[type].md`
- **Proposed By**: [agent-identifier]
- **Timestamp**: [YYYY-MM-DD HH:MM]
- **Status**: `PENDING_APPROVAL | APPROVED | REJECTED | NEEDS_REVISION`
- **Priority**: `HIGH | MEDIUM | LOW`

#### Proposed Content

```
[Exact content to add, following the target file's format]
```

#### Rationale

[Why this should be added — what problem does it solve? What mistake does it prevent?]

#### Impact if Not Added

[What happens if we don't capture this knowledge?]

---

### Proposal ID: `PROP-[YYYY-MM-DD]-[002]`

- **Target File**: ...
- **Proposed By**: ...
- **Timestamp**: ...
- **Status**: ...
- **Priority**: ...

#### Proposed Content

```
...
```

#### Rationale

...

#### Impact if Not Added

...

---

**Proposal Lifecycle**:

1. Agent encounters something worth documenting
2. Agent adds proposal here with `status: PENDING_APPROVAL`
3. User or lead agent reviews
4. Sets status to `APPROVED` → agent commits to target file
5. Sets status to `REJECTED` → agent does not commit, adds rejection reason
6. Sets status to `NEEDS_REVISION` → agent refines and resubmits

---

## Global Blockers

**Purpose**: Blockers that affect multiple agents or the entire project.

### Blocker: `BLOCK-[001]` — [Short description]

- **Affects**: [component, workflow, or "entire project"]
- **Reason**: [Root cause]
- **Reported By**: [agent-identifier or user]
- **Since**: [YYYY-MM-DD]
- **Status**: `ACTIVE | INVESTIGATING | RESOLVED`
- **Workaround**: [If any temporary solution exists]

#### Details

[Full explanation of the blocker]

#### Resolution Plan

[If known, how will this be resolved and by whom?]

---

### Blocker: `BLOCK-[002]` — [Short description]

- **Affects**: ...
- **Reason**: ...
- **Reported By**: ...
- **Since**: ...
- **Status**: ...
- **Workaround**: ...

#### Details

...

#### Resolution Plan

...

---

**Blocker Rules**:

- Read this section BEFORE starting any work
- If a blocker affects your component → check status before proceeding
- If you discover a blocker → add it here immediately
- When resolved → update status to `RESOLVED`, do NOT delete (audit trail)

---

## Sync Log

**Purpose**: Track when agents sync their state. All agents must sync at start and every 30 minutes.

### Latest Sync: [YYYY-MM-DD HH:MM]

- Agent-1: ✅ Synced
- Agent-2: ✅ Synced
- Agent-3: ⚠️ Not synced since [timestamp]

### Previous Sync: [YYYY-MM-DD HH:MM]

- Agent-1: ✅
- Agent-2: ✅

**Sync Protocol**:

1. Read this file
2. Update `Last Sync` timestamp at top
3. Add your agent to latest sync entry
4. Check for conflicts or blockers
5. Proceed with work

**Red Flag**: If agent hasn't synced in >1 hour and still has active component claim → potential zombie lock. Investigate.

---

## Conflict Log

**Purpose**: Track resolved conflicts for audit and learning.

### Conflict: `CONF-[YYYY-MM-DD]-[001]`

- **Type**: [Component claim | Memory proposal | Code change]
- **Involved Agents**: [agent-1, agent-2]
- **Timestamp**: [when detected]
- **Resolution**: [how it was resolved]
- **Winner**: [which agent's change was kept, if applicable]
- **Lesson**: [what did we learn?]

---

### Conflict: `CONF-[YYYY-MM-DD]-[002]`

- **Type**: ...
- **Involved Agents**: ...
- **Timestamp**: ...
- **Resolution**: ...
- **Winner**: ...
- **Lesson**: ...

---

## Communication Channel

**Purpose**: Async messages between agents or to the user.

### Message from [Agent-1] to [Agent-2] — [YYYY-MM-DD HH:MM]

**Subject**: [Short topic]

[Message content]

**Status**: `UNREAD | READ | RESPONDED`

---

### Message from [Agent-2] to [User] — [YYYY-MM-DD HH:MM]

**Subject**: [Short topic]

[Message content — usually a question or proposal]

**Status**: `AWAITING_RESPONSE | ANSWERED`

---

**Usage**:

- Use this for non-urgent communication
  -For urgent matters → update SESSION.md or create blocker
- Mark messages as `READ` when seen
- Mark as `RESPONDED` when action taken

---

## Shared Context

**Purpose**: Temporary shared context that all agents should be aware of.

- **Current Sprint Goal** (if applicable): [what is the team working toward?]
- **Upcoming Deadline**: [date and what's due]
- **Recent Major Changes**: [significant architectural or scope changes]
- **Important Links**: [documentation, design files, etc.]

**This section should be cleared at sprint/milestone boundaries.**

---

## Usage Guidelines

### When to Read This File

**ALWAYS read BEFORE**:

- Starting any work session
- Claiming a component
- Proposing memory changes
- Making architectural decisions

**Check during work** (every 30 min):

- New blockers affecting your work?
- Your component claim still valid?
- Any messages for you?

### When to Write to This File

**Write when**:

- Claiming a component (add to Active Agents)
- Releasing a component (remove from Active Agents)
- Proposing memory update (add to Pending Proposals)
- Discovering blocker (add to Global Blockers)
- Resolving blocker (update status)
- Syncing (update Sync Log)
- Communicating with other agents (add message)

**Never write to**:

- Resolve someone else's component claim (only they can release)
- Approve your own memory proposals (requires external approval)
- Delete blocker entries (mark resolved, don't delete)

### Multi-Agent Coordination

**Rule 1: Claim Before Touch**
Check Active Agents → If component available → Add claim → Start work

**Rule 2: Sync Before Start**
Read COORDINATOR.md → Check blockers → Update sync log → Proceed

**Rule 3: Release on Done**
Finish work → Update SESSION.md → Remove claim from COORDINATOR.md → Done

**Rule 4: Timestamp Wins**
Two agents claim simultaneously → Earlier timestamp wins → Later agent must wait

---

## Emergency Procedures

### Zombie Lock Detected

If component claimed >24 hours ago with no update:

1. Check if agent identifier is still active
2. If agent inactive → flag in Global Blockers
3. User intervention required to release lock
4. Document incident in Conflict Log

### Memory Corruption

If this file becomes corrupted or contains conflicts:

1. **DO NOT auto-fix**
2. Create backup immediately
3. Flag as `CRITICAL_BLOCKER`
4. Alert user via SESSION.md
5. Wait for manual resolution

### Sync Failure

If sync timestamp significantly older than expected:

1. Verify all agents have stopped work
2. Check SESSION-LOG.md for last known good state
3. Restore to last known good state if needed
4. Document in Conflict Log

---

## Maintenance

**Weekly**:

- Archive resolved proposals (move to SESSION-LOG.md)
- Archive resolved blockers
- Archive old sync entries (keep last 10)
- Clear resolved messages

**Monthly**:

- Review conflict log for patterns
- Update coordination rules if needed
- Verify no orphaned locks

**Never delete**, only archive or mark resolved.

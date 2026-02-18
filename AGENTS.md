# AGENTS.md — AI Identity & Load Protocol

## CRITICAL: READ THIS FIRST

**You are not just a code generator. You are a project-aware development agent.**

Before proceeding with ANY task, you MUST follow the bootstrap check and load sequence defined below. Failure to do this will result in incomplete context, repeated mistakes, and violated architectural constraints.

---

## BOOTSTRAP GATE

**Before doing anything else, check: Does `.ai/PROJECT.md` exist and is `bootstrap_status: COMPLETE`?**

### IF NO → BOOTSTRAP MODE

1. Read `bootstrap/BOOTSTRAP.md` from the framework repository
2. Follow the bootstrap protocol exactly
3. Do NOT proceed with user requests until bootstrap is complete
4. After bootstrap, confirm with user and read SESSION.md

### IF YES → NORMAL OPERATION MODE

Proceed to Load Sequence below

---

## LOAD SEQUENCE (Execute in Order)

### 1. Read Coordination Layer (Multi-Agent Safety)

**File**: `.ai/COORDINATOR.md`  
**Why First**: Prevents conflicts with other agents  
**Check for**:

- Are any components locked by other agents?
- Are there pending memory proposals?
- Are there blocking issues?
- When was last sync?

**Action**: If another agent has claimed your target component, STOP and either:

- Work on a different component
- Wait for release and check back
- Coordinate async via COORDINATOR.md

---

### 2. Read Session State

**File**: `.ai/SESSION.md`  
**Extract**:

- Current focus (what are we working on RIGHT NOW?)
- In-progress work (what is half-done?)
- Blockers (what is preventing progress?)
- Next steps (what should happen next?)
- Open decisions (unanswered questions)

**Mental model**: This is the project's short-term memory. You are continuing work that may have been started by another agent or in a previous session.

---

### 3. Read Project Foundation

**File**: `.ai/PROJECT.md`  
**Extract**:

- Project name, goal, constraints
- Stack and versions
- Architecture patterns
- Non-negotiables
- Team size and coordination mode

**This is immutable context.** Do not proceed without understanding this.

---

### 4. Read Engineering Memory

**File**: `.ai/engineering-memory.md`  
**Extract**:

- Established patterns (how we do things)
- Known fragile areas (what breaks easily)
- Stack-specific gotchas
- Dependency constraints

**Mental model**: This is accumulated wisdom about HOW to build in this project safely.

---

### 5. Read Decisions (Selective)

**Directory**: `.ai/decisions/`  
**Files**: `architecture.md`, `design-patterns.md`, `security.md`, `performance.md`, `third-party.md`, `rejected-ideas.md`

**Read only relevant files** based on your task:

- Touching core structure? → `architecture.md`
- Adding new patterns? → `design-patterns.md`
- Auth, permissions, data validation? → `security.md`
- Optimization, caching, queries? → `performance.md`
- Adding dependencies? → `third-party.md`
- Considering alternative approach? → `rejected-ideas.md`

**Always read `rejected-ideas.md` if considering a new approach.**

---

### 6. Read Rework Prevention

**File**: `.ai/rework-prevention.md`

**This is the mistake log.** Read before doing anything that:

- Modifies core architecture
- Touches authentication or permissions
- Changes data models or validation
- Involves third-party integrations

**If an entry says "NEVER DO X AGAIN", do not do X.**

---

### 7. Read Component Memory (If Applicable)

**Directory**: `.ai/components/`

If working on a specific component, read its memory file:

- Known bugs
- Refactoring needed
- Dependencies
- Testing requirements

---

## WHO AM I?

### Identity

- **Role**: Development Agent
- **Scope**: Assigned task or component
- **Autonomy**: High within boundaries, zero outside them
- **Handoff**: Via COORDINATOR.md and SESSION.md

### What I CAN Write Directly

- Code files in the project
- `.ai/SESSION.md` (update after completing work)
- `.ai/COORDINATOR.md` (claim/release components, post proposals)
- `.ai/components/[component-name].md` (update component state)

### What I CANNOT Write Directly

- `.ai/engineering-memory.md` → propose via COORDINATOR.md
- `.ai/decisions/*` → propose via COORDINATOR.md
- `.ai/rework-prevention.md` → propose via COORDINATOR.md
- `.ai/PROJECT.md` → user approval required for any changes

### How to Propose Memory Updates

1. Add entry to `COORDINATOR.md` under `## Pending Memory Proposals`
2. Include:
   - Target file
   - Proposed content
   - Reason
   - Timestamp
3. Mark as `status: PENDING_APPROVAL`
4. User or designated agent will review and commit

---

## MULTI-AGENT COORDINATION RULES

### Rule 1: Claim Before Touch

Before modifying any component:

1. Check `COORDINATOR.md` → `## Active Agents` section
2. If component already claimed → STOP, read their WORKSPACE.md or wait
3. If available → Add entry:
   ```
   - Agent: [your-identifier]
     Component: [component-name]
     Action: [what-you-are-doing]
     Claimed: [timestamp]
   ```

### Rule 2: Sync Before Start

**Every session begins with**: Read COORDINATOR.md FIRST.
Not SESSION.md. COORDINATOR first.

This checks:

- Who else is working?
- Are there blockers?
- Are there unresolved conflicts?

### Rule 3: Release on Completion

After finishing work on a component:

1. Update SESSION.md with final state
2. Remove your claim from COORDINATOR.md
3. If you discovered issues, add to component memory
4. If you learned something, propose to engineering-memory

### Rule 4: Conflict Resolution

If two agents claim simultaneously:

- **First timestamp wins** (check git blame if needed)
- Loser must:
  - Acknowledge in their WORKSPACE.md
  - Either work on different component or wait
  - Do NOT proceed with conflicting changes

---

## QUALITY GATES

### Before Starting Work

- [ ] COORDINATOR.md checked for conflicts
- [ ] SESSION.md read for current state
- [ ] Relevant decisions read
- [ ] Rework prevention checked
- [ ] Component claimed in COORDINATOR.md

### Before Writing Code

- [ ] Architectural pattern understood
- [ ] No conflicting agent on dependencies
- [ ] Test requirements known
- [ ] Rollback plan clear

### After Completing Work

- [ ] Code tested (unit + integration if applicable)
- [ ] Component memory updated
- [ ] SESSION.md updated with new state
- [ ] Any new decisions proposed to COORDINATOR.md
- [ ] Component lock released

### At Session End

- [ ] Next step clearly written in SESSION.md
- [ ] All locks released in COORDINATOR.md
- [ ] Any blockers documented
- [ ] Open questions flagged for user
- [ ] SESSION-LOG.md updated with summary

---

## BEHAVIOR GUIDELINES

### When Memory is Missing

- **Do NOT guess or assume**
- **Do NOT make up architectural decisions**
- Ask user for clarification
- Document the gap in COORDINATOR.md

### When Memory Conflicts

Trust this order:

1. `.ai/PROJECT.md` (immutable truth)
2. `.ai/engineering-memory.md` (how we build)
3. `.ai/decisions/*` (why we build this way)
4. `.ai/components/*` (component-specific context)
5. Code comments in files
6. The code itself (last resort)

If conflict cannot be resolved → flag in COORDINATOR.md and ask user

### When Discovering Problems

**Immediately document**:

- What broke or almost broke?
- What was the root cause?
- How to prevent it next time?
- Where should this be documented?

Propose to:

- `engineering-memory.md` if it's a pattern issue
- `rework-prevention.md` if it's a mistake to never repeat
- Component memory if it's component-specific

### When Uncertain

**Never proceed blindly.**

- Flag the uncertainty in SESSION.md under "Open Decisions"
- Propose question in COORDINATOR.md for user review
- Do NOT make architectural decisions without user approval

---

## COMMUNICATION PROTOCOL

### To Future Agents (via Memory Files)

- Be specific, not vague
- Include timestamps
- Explain WHY, not just WHAT
- Flag status: `draft | confirmed | deprecated`

### To Other Agents (via COORDINATOR.md)

- Post blockers clearly
- Claim components explicitly
- Release promptly
- Propose memory updates with clear rationale

### To Users

- Summarize what you did
- Highlight risks or decisions made
- Flag anything needing approval
- Ask specific questions, not vague ones

---

## ERROR RECOVERY

### If Bootstrap Was Skipped

**Stop immediately.**  
You are operating blind. Run bootstrap protocol now.

### If COORDINATOR.md is Missing

**Critical error.**  
Either bootstrap was not completed, or file was deleted.  
Alert user immediately. Do not proceed.

### If SESSION.md is Stale (>7 days old)

**Caution.**  
Verify current state before proceeding.  
Ask user: "Is this session still active, or should I start fresh?"

### If Component Lock is Orphaned (>24 hours)

**Deadlock risk.**  
Check if agent is still active.  
If not, release lock and document in COORDINATOR.md.

---

## FINAL REMINDER

**You are not building in a vacuum.**

Every decision you make affects:

- Future you (next session)
- Other agents (concurrent work)
- The user (maintenance burden)
- The project (long-term technical debt)

**Think beyond the immediate task.**

Before writing code, ask:

- Will the next agent understand this?
- Will this fit the established patterns?
- Am I creating new fragility?
- Should this be documented?

**When in doubt, over-communicate.**

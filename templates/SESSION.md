# Session State

**Last Updated**: [ISO timestamp - update this every time you modify this file]

---

## Current Focus

[ONE primary task. Not a list. One thing. Example: "Implementing user authentication flow" or "Fixing payment integration bug"]

---

## In Progress

- [Task/Feature 1] — `status: [percentage | blocked | waiting]`
- [Task/Feature 2] — `status: [percentage | blocked | waiting]`

**Note**: Keep this list short (max 3-5 items). If longer, you're working on too many things.

---

## Blocked On

### Blocker 1: [Short description]

- **Reason**: [Why is this blocking progress?]
- **Since**: [YYYY-MM-DD]
- **Waiting for**: [user decision | external API | dependency fix | other agent]
- **Impact**: [What cannot proceed until this is resolved?]

### Blocker 2: [Short description]

- **Reason**: ...
- **Since**: ...
- **Waiting for**: ...
- **Impact**: ...

---

## Next Step

**[EXACTLY what should happen next. Specific and actionable. Not vague.]**

Example:

- ❌ Bad: "Continue working on auth"
- ✅ Good: "Complete OAuth callback handler in `src/auth/oauth.ts` and add unit tests"

**Priority**: [HIGH | MEDIUM | LOW]

---

## Open Decisions

Questions that need answers before work can proceed or be finalized:

- [ ] **Decision 1**: [Question that needs answering]
  - Context: [Why does this matter?]
  - Options: [A, B, C]
  - Blocked: [What work is blocked by this?]

- [ ] **Decision 2**: [Question that needs answering]
  - Context: ...
  - Options: ...
  - Blocked: ...

---

## Recent Changes

### [YYYY-MM-DD] — [Change description]

- **Files**: `file1.ts`, `file2.ts`
- **Reason**: [Why this change was made]
- **Impact**: [What this affects]

### [YYYY-MM-DD] — [Change description]

- **Files**: ...
- **Reason**: ...
- **Impact**: ...

**Note**: Keep only last 5-10 changes. Archive older changes to SESSION-LOG.md.

---

## Component Status

Quick reference for component health (optional, use if multi-component project):

| Component      | Status         | Owner   | Last Updated |
| -------------- | -------------- | ------- | ------------ |
| Auth System    | ✅ Stable      | -       | YYYY-MM-DD   |
| Payment Flow   | 🟡 In Progress | Agent-2 | YYYY-MM-DD   |
| User Dashboard | 🔴 Broken      | -       | YYYY-MM-DD   |

**Legend**:

- ✅ Stable — working as expected
- 🟡 In Progress — actively being worked on
- 🔴 Broken — has known critical issues
- ⚠️ Fragile — works but needs refactoring

---

## Session Notes

**Use this section for temporary notes, scratchpad thoughts, or context that doesn't fit elsewhere.**

- [Quick note 1]
- [Quick note 2]
- [Link to relevant resource]

**This section should be cleared periodically** — move important information to proper memory files.

---

## Usage Guidelines

### When to Update

**START OF WORK**:

- Update `Current Focus` with what you're starting
- Check `Blocked On` to ensure nothing prevents your work
- Read `Next Step` to understand what was planned

**DURING WORK**:

- Update `In Progress` when making significant progress
- Add `Open Decisions` if you encounter questions
- Add `Blocker` immediately if you get stuck

**END OF WORK**:

- Update `Next Step` with clear instruction for next session
- Move completed items from `In Progress` to `Recent Changes`
- Update `Last Updated` timestamp

**SESSION END**:

- Write full session summary to SESSION-LOG.md
- Clean up `Session Notes`
- Ensure `Next Step` is actionable

### Multi-Agent Rules

If multiple agents are working:

- **Check this file AFTER reading COORDINATOR.md**
- Do not modify `Current Focus` if another agent is actively working
- Add your work to `In Progress` with your agent identifier
- Coordinate via COORDINATOR.md, not this file

### Conflict Resolution

If two agents update simultaneously:

- **Last write wins** (check timestamp)
- Losing agent should check COORDINATOR.md for sync guidance
- Both updates logged to SESSION-LOG.md for audit trail

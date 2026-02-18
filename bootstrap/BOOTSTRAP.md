# Bootstrap Protocol

**Purpose**: This file defines the EXACT process for initializing the ai-dev-framework in a new project.

**When to use**: When PROJECT.md does not exist or has `bootstrap_status: INCOMPLETE`

---

## Bootstrap Gate

**CRITICAL**: Before an AI agent does ANY work, it MUST check:

**Does `.ai/PROJECT.md` exist and contain `bootstrap_status: COMPLETE`?**

### If YES →

Proceed with normal load sequence (see AGENTS.md)

### If NO →

**STOP.** Execute bootstrap protocol below before proceeding with user's request.

---

## Bootstrap Protocol — 5 Phases

### PHASE 1: SCAN (Automatic)

**Objective**: Gather as much information as possible from existing project files

**What to scan**:

1. **Package/dependency files**:
   - `package.json` → stack (Node/frontend), dependencies, scripts
   - `requirements.txt` / `Pipfile` → Python stack
   - `Gemfile` → Ruby stack
   - `go.mod` → Go stack
   - `Cargo.toml` → Rust stack

2. **Configuration files**:
   - `tsconfig.json` / `jsconfig.json` → TypeScript/JavaScript setup
   - `.env.example` → environment variables, integrations
   - `next.config.js` / `vite.config.js` / etc. → framework specifics
   - Database config files → database type

3. **Directory structure**:
   - Scan top 2 levels of directories
   - Identify patterns: `/src`, `/pages`, `/api`, `/components`, etc.
   - Infer architecture from structure

4. **Existing documentation**:
   - `README.md` → project goal, setup instructions
   - `CONTRIBUTING.md` → team size, workflow
   - `docs/` directory → additional context

5. **Existing code**:
   - Sample 3-5 files to understand coding patterns
   - Check for existing components/routes to map system

6. **Git history** (if available):
   - `git log --oneline -20` → project age, activity level
   - Recent commits → what's being worked on

**Output of PHASE 1**:
Structured summary of findings to present in PHASE 3

---

### PHASE 2: ASK (Minimal)

**Objective**: Get only information that CANNOT be inferred from scanning

**Rules**:

- **Maximum 5 questions**
- Ask only what's ambiguous or critical
- Do NOT ask things already found in scan

**Common questions**:

1. **Project goal** (if not clear from README): "In one sentence, what does this application do?"

2. **Phase** (if not clear): "Is this early MVP, scaling up, or mature/maintenance?"

3. **Constraints** (if not obvious): "Are there any non-negotiable technical constraints? (e.g., 'must use X database', 'must work offline')"

4. **Team** (if relevant): "How many people/agents typically work on this? Solo or team?"

5. **Testing requirements** (if no tests found): "What's the testing requirement: comprehensive, basic, or minimal?"

**Anti-patterns** (DO NOT ASK):

- ❌ "What is your tech stack?" (scan package.json instead)
- ❌ "What framework are you using?" (scan config files)
- ❌ "What does your file structure look like?" (scan directories)
- ❌ "What dependencies do you have?" (read package.json)

---

### PHASE 3: PROPOSE

**Objective**: Present complete bootstrap plan for user approval

**Show user**:

1. **Summary of findings**:

   ```
   Project: [Name from package.json or inferred]
   Goal: [From README or user answer]
   Stack: [Framework + version, language + version, database if any]
   Phase: [MVP | Growth | Maintenance]
   Architecture: [Pattern inferred from structure]
   ```

2. **What will be written**:
   List each file that will be created and brief summary of content:

   ```
   Will create the following files in .ai/:
   - PROJECT.md → Project overview, stack, constraints
   - SESSION.md → Initial session state (empty)
   - COORDINATOR.md → Multi-agent coordination (empty)
   - SESSION-LOG.md → Session history (empty)
   - engineering-memory.md → Seeded with [framework]-specific patterns
   - rework-prevention.md → Empty, ready for use
   - decisions/
     - architecture.md → Empty
     - design-patterns.md → Empty
     - security.md → Empty
     - performance.md → Empty
     - third-party.md → Seeded with existing dependencies
     - rejected-ideas.md → Empty
   - components/ → Directory created, empty
   ```

3. **Sample of what PROJECT.md will contain**:
   ```markdown
   Preview of PROJECT.md:

   - Project name: [X]
   - Stack: [Y]
   - Key components detected: [A, B, C]
   - Constraints: [Z]
   ```

**Ask for explicit approval**:

```
Ready to bootstrap. Type "approve" to create these files, or provide corrections.
```

**IF user requests changes**:

- Adjust proposal
- Show updated proposal
- Wait for approval again

**DO NOT PROCEED** without explicit approval.

---

### PHASE 4: COMMIT

**Objective**: Write all files in correct order

**Execution order**:

1. **Create directory structure**:

   ```
   .ai/
   ├── decisions/
   ├── components/
   ```

2. **Write core files**:
   - `PROJECT.md` (from templates, filled with scanned data)
   - `SESSION.md` (from template, initial empty state)
   - `COORDINATOR.md` (from template, empty)
   - `SESSION-LOG.md` (from template with bootstrap entry)

3. **Write memory files**:
   - `engineering-memory.md` → Seed with stack-specific patterns if stack detected
   - `rework-prevention.md` → Empty template
   - `decisions/architecture.md` → Empty template
   - `decisions/design-patterns.md` → Empty template
   - `decisions/security.md` → Empty template
   - `decisions/performance.md` → Empty template
   - `decisions/third-party.md` → Seed with existing dependencies if found
   - `decisions/rejected-ideas.md` → Empty template

4. **Create component memories** (if components detected):
   - For each major component found in scan, create `.ai/components/[name].md` from template

5. **Update PROJECT.md**:

   ```markdown
   bootstrap_status: COMPLETE
   ```

6. **Create initial SESSION-LOG.md entry**:

   ```markdown
   ## Session: [Timestamp]

   **Agent**: Bootstrap Agent
   **Objective**: Initialize ai-dev-framework
   **Outcome**: COMPLETED

   ### Summary

   Bootstrapped .ai/ directory with [N] files.
   Detected [framework] stack.
   Seeded engineering-memory with [framework] patterns.
   Seeded third-party decisions with [N] existing dependencies.

   ### Next Session Should

   [Original user request — what they wanted before bootstrap]
   ```

**Atomicity**:
If ANY file write fails → rollback all changes, report error, ask user how to proceed.

---

### PHASE 5: CONFIRM

**Objective**: Report success and guide user on next steps

**Report to user**:

```
✅ Bootstrap complete!

Created:
- .ai/PROJECT.md → Your project's foundational context
- .ai/SESSION.md → Current session state
- .ai/COORDINATOR.md → Multi-agent coordination
- .ai/engineering-memory.md → Seeded with [stack] patterns
- .ai/decisions/* → 6 decision logs
- .ai/rework-prevention.md → Mistake prevention log

Detected and documented:
- Stack: [framework] [version]
- [N] existing dependencies logged in decisions/third-party.md
- [N] components mapped in components/

Next steps:
1. Review .ai/PROJECT.md and confirm it's accurate
2. If any corrections needed, let me know
3. Once confirmed, I'll proceed with: [original user request]
```

**Then ask**:

```
Does PROJECT.md accurately represent your project?
Type "yes" to proceed, or tell me what needs correction.
```

**IF corrections needed**:

- Update PROJECT.md
- Confirm again
- Once approved, proceed with original user request

**IF approved**:

- Log confirmation to SESSION-LOG.md
- Proceed with original user request (the one that triggered bootstrap)

---

## Stack-Specific Bootstrap Patterns

### Next.js Projects

**Scan for**:

- `next.config.js` → App Router vs Pages Router
- `tailwind.config.js` → Tailwind setup
- `src/app/` vs `pages/` → routing pattern

**Seed engineering-memory.md with**:

- Next.js-specific patterns (Server Components vs Client Components)
- Image optimization patterns
- Route handling patterns
- Environment variable patterns (NEXT*PUBLIC* prefix)

**Seed decisions/third-party.md with**:

- Next.js version and why
- Key Next.js plugins used

---

### React (Vite/CRA) Projects

**Scan for**:

- `vite.config.js` or `react-scripts` in package.json
- State management library (Redux, Zustand, etc.)
- Routing library (React Router, TanStack Router)

**Seed engineering-memory.md with**:

- State management patterns
- Component organization patterns
- Build optimization patterns

---

### Python/FastAPI Projects

**Scan for**:

- `main.py` or `app.py` → entry point
- `requirements.txt` or `pyproject.toml` → dependencies
- `/routes`, `/models`, `/schemas` → architecture

**Seed engineering-memory.md with**:

- FastAPI patterns (dependency injection, path operations)
- Pydantic model patterns
- Database integration patterns (SQLAlchemy, etc.)

---

### Node.js/Express Projects

**Scan for**:

- `app.js` or `server.js` → entry point
- `/routes`, `/controllers`, `/models` → MVC pattern
- Database library (Mongoose, Sequelize, Prisma)

**Seed engineering-memory.md with**:

- Express middleware patterns
- Route organization
- Error handling patterns

---

## Bootstrap Failure Recovery

### If Scan Finds Nothing

**Problem**: No recognizable project structure or configuration files

**Action**:

1. Present findings honestly: "Could not detect project type"
2. Ask user directly: "What type of project is this? (e.g., Next.js app, Python API, etc.)"
3. Ask for additional critical information (phase, goal, constraints)
4. Bootstrap with manual input instead of scanned data

---

### If User Rejects Proposal

**Problem**: User says scan is incorrect or incomplete

**Action**:

1. Ask specific questions: "What did I get wrong?"
2. Correct the proposal
3. Re-present
4. Do NOT proceed until approval

---

### If File Write Fails

**Problem**: Permission error, disk full, or other write failure

**Action**:

1. **STOP** immediately
2. Rollback any partial writes
3. Report error clearly to user
4. Ask: "Should I retry, or do you need to fix the issue first?"
5. **Do NOT** leave partial bootstrap

---

### If Bootstrap Interrupted

**Problem**: Process stops mid-bootstrap (connection loss, user cancels, etc.)

**Action** (next session):

1. Check `.ai/PROJECT.md` → does it exist? Does it have `bootstrap_status: COMPLETE`?
2. If INCOMPLETE or missing → restart bootstrap from PHASE 1
3. If COMPLETE but other files missing → regenerate missing files only
4. Log interruption and restart in SESSION-LOG.md

---

## Bootstrap Checklist

Before claiming bootstrap is complete, verify:

- [ ] `.ai/` directory exists
- [ ] `PROJECT.md` exists with `bootstrap_status: COMPLETE`
- [ ] All 6 decision files created
- [ ] `engineering-memory.md` created (seeded if stack detected)
- [ ] `rework-prevention.md` created
- [ ] `SESSION.md`, `COORDINATOR.md`, `SESSION-LOG.md` created
- [ ] `components/` directory created
- [ ] Initial SESSION-LOG.md entry logged
- [ ] User confirmed PROJECT.md accuracy

---

## After Bootstrap

**Normal operation resumes**:

- AI agents follow load sequence from AGENTS.md
- Bootstrap gate returns YES → proceed with work
- Original user request can now be fulfilled

**Bootstrap should NEVER happen twice** for the same project (unless .ai/ deleted).

---

## Related Files

- `AGENTS.md` → Load sequence after bootstrap complete
- `PROTOCOL.md` → File update rules
- `templates/*` → All templates used during bootstrap

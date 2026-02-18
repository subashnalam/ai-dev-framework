# ai-dev-framework

> **Give your AI a memory. Give your project a brain.**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
![Works with any AI](https://img.shields.io/badge/works%20with-any%20AI%20copilot-blue)
![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20macOS%20%7C%20Linux-lightgrey)

A structured memory system for AI-assisted development. Drop it into any project and every AI session starts **informed** — not blind.

Works with **Cursor, GitHub Copilot, Claude, Gemini, ChatGPT**, or any AI coding assistant.

---

## The Problem

Every time you start a new AI coding session, the AI starts from zero:

| Without this framework                                    | With this framework                         |
| --------------------------------------------------------- | ------------------------------------------- |
| ❌ No memory of past decisions                            | ✅ Reads decision log instantly             |
| ❌ Repeats the same mistakes                              | ✅ Rework prevention log blocks repeats     |
| ❌ Doesn't know why things were built this way            | ✅ Full decision rationale available        |
| ❌ Multi-agent sessions conflict and overwrite each other | ✅ Coordination protocol prevents conflicts |
| ❌ Each session re-discovers the project                  | ✅ Project context loads in seconds         |

---

## How It Works

Two layers. One principle: **the AI reads before it writes.**

```
Layer 1 — Framework (this repo)       Layer 2 — Project Memory (per project)
─────────────────────────────         ──────────────────────────────────────
ai-dev-framework/                     your-project/
├── AGENTS.md        ← AI rules           └── .ai/
├── PROTOCOL.md      ← File rules             ├── PROJECT.md       ← What is this?
├── templates/       ← Blueprints             ├── SESSION.md       ← Where are we now?
├── bootstrap/       ← Init protocol          ├── engineering-memory.md ← How was it built?
├── docs/            ← DOD checklists         ├── rework-prevention.md  ← What not to repeat?
├── init.sh          ← Linux/macOS setup      ├── decisions/       ← Why this way?
└── init.ps1         ← Windows setup          └── components/      ← Component health
```

**Layer 1** lives here — universal, never modified per project.  
**Layer 2** lives inside your project — unique to it, scaffolded from Layer 1 templates.

---

## Quick Start

### 1. Clone the framework (one time)

```bash
# Linux / macOS
git clone https://github.com/your-username/ai-dev-framework.git
```

```powershell
# Windows
git clone https://github.com/your-username/ai-dev-framework.git
```

### 2. Scaffold your project

```bash
# Linux / macOS — run from inside your project directory
bash /path/to/ai-dev-framework/init.sh
```

```powershell
# Windows — run from inside your project directory
powershell -ExecutionPolicy Bypass -File "C:\path\to\ai-dev-framework\init.ps1"
```

This creates a `.ai/` folder in your project with all the memory files ready to fill in.

### 3. Tell your AI where to start

Paste this at the start of your first session:

```
Read AGENTS.md in the ai-dev-framework repo, then follow the load sequence.
The project memory is in .ai/ — start with bootstrap if PROJECT.md is incomplete.
```

That's it. The AI reads the files, runs the bootstrap protocol, and starts working with full context.

---

## What Gets Created

After running `init.sh` / `init.ps1`, your project gets:

```
your-project/
└── .ai/
    ├── PROJECT.md            ← Project goal, stack, constraints, architecture
    ├── SESSION.md            ← Current focus, blockers, next steps
    ├── COORDINATOR.md        ← Multi-agent coordination & component locks
    ├── SESSION-LOG.md        ← Chronological history of every session
    ├── WORKSPACE.md          ← Agent scratchpad for current task
    ├── engineering-memory.md ← Patterns that work, gotchas, fragile areas
    ├── rework-prevention.md  ← Mistakes made + how to never repeat them
    ├── decisions/
    │   ├── architecture.md   ← Why the system is structured this way
    │   ├── design-patterns.md← Code patterns chosen and why
    │   ├── security.md       ← Auth, validation, secrets decisions
    │   ├── performance.md    ← Optimizations with before/after benchmarks
    │   ├── third-party.md    ← Every library choice with alternatives considered
    │   └── rejected-ideas.md ← Approaches tried and abandoned (critical!)
    └── components/
        └── _TEMPLATE.md      ← Copy this for each major component
```

---

## The Bootstrap Protocol

The first time an AI opens a project with this framework, it runs a 5-phase bootstrap:

1. **SCAN** — Auto-reads `package.json`, config files, directory structure, README
2. **ASK** — Asks at most 5 questions (only what it can't infer)
3. **PROPOSE** — Shows exactly what it will write, waits for your approval
4. **COMMIT** — Writes all files atomically
5. **CONFIRM** — Reports what was created, asks you to verify `PROJECT.md`

After that, every future session loads in seconds — no re-explaining needed.

Full protocol: [`bootstrap/BOOTSTRAP.md`](bootstrap/BOOTSTRAP.md)

---

## Multi-Agent Coordination

Running Cursor + Claude + Copilot on the same project? Three rules prevent conflicts:

**Rule 1 — Claim Before Touch**  
Agent registers which component it's working on in `COORDINATOR.md` before touching any file. If already claimed → waits or works elsewhere.

**Rule 2 — Shared Memory is Read-Only**  
`engineering-memory.md`, `rework-prevention.md`, and decision logs are never written directly during a session. Changes are proposed in `COORDINATOR.md` and committed only at sync points.

**Rule 3 — Sync Before Start**  
Every agent reads `COORDINATOR.md` first. Every time. Non-negotiable.

---

## Core Principles

**TRUST** — Every AI write is a draft until you confirm it. Status flags: `draft | confirmed | deprecated`

**SCOPE** — Rules apply where relevant. Every rule has scope: `global | project:<name> | stack:<name>`

**FEEDBACK** — Knowledge that works gets reinforced. Knowledge unused for 90 days gets flagged. Knowledge that caused harm gets deprecated immediately.

---

## Five Questions the AI Answers on Load

```
1. WHAT IS THIS?        → .ai/PROJECT.md
2. WHERE ARE WE NOW?    → .ai/SESSION.md
3. HOW WAS IT BUILT?    → .ai/engineering-memory.md
4. WHY THIS WAY?        → .ai/decisions/*
5. WHAT NOT TO REPEAT?  → .ai/rework-prevention.md
```

---

## Quality Gates

Two Definition of Done checklists for consistent quality:

- [`docs/api-dod-checklist.md`](docs/api-dod-checklist.md) — Before shipping any API endpoint
- [`docs/ui-dod-checklist.md`](docs/ui-dod-checklist.md) — Before shipping any UI feature

---

## How to Evolve This System

This framework is designed to grow. Here's how:

### Improve the templates

The templates in `templates/` are starting points. If you find a section missing or a pattern that should be standard, edit the template and submit a PR. Every improvement benefits everyone who clones this.

### Add stack-specific bootstrap patterns

`bootstrap/BOOTSTRAP.md` has seeding patterns for Next.js, React, Python/FastAPI, and Node/Express. If you use a different stack, add a section — what to scan for, what to seed into `engineering-memory.md`.

### Add new decision categories

The `decisions/` folder covers architecture, patterns, security, performance, third-party, and rejected ideas. If your domain needs more (e.g., `accessibility.md`, `data-privacy.md`), add a template and document it in `PROTOCOL.md`.

### Improve the init scripts

`init.sh` and `init.ps1` are intentionally simple. If you want smarter bootstrapping (e.g., auto-detecting stack and pre-filling `PROJECT.md`), that's a great contribution.

### Share what you learn

The most valuable thing you can add is real examples. If a pattern in `engineering-memory.md` saved you hours, or a `rejected-ideas.md` entry prevented a mistake — share it as a PR with context.

**Contributing rule**: Test in a real project first. Document the rationale. Keep it simple — if a rule is too complex to follow consistently, it's a bad rule.

---

## FAQ

**Does this work with any AI?**  
Yes. It's plain markdown files. Any AI that can read files works — Cursor, Copilot, Claude, Gemini, ChatGPT, etc.

**Do I commit `.ai/` to git?**  
Yes — it's your project's memory. Treat it like documentation. Add `.ai/archives/` to `.gitignore` to skip old session logs.

**What about secrets in `.ai/`?**  
Never put secrets in `.ai/` files. Use environment variables. If you need private notes, add a `.ai/private/` folder to your project's `.gitignore`.

**Do I need this for small projects?**  
Probably not for a weekend hack. Most valuable for projects with multiple sessions, multiple contributors, or complex domain logic.

**What if the AI ignores the instructions?**  
Point it explicitly to `AGENTS.md`. Most issues come from the AI not reading the load sequence. Try: _"Read AGENTS.md first, then follow the load sequence exactly."_

**Can I customize the templates?**  
Yes. They're starting points. Keep the core structure so the AI knows where to look, but add/remove sections freely.

---

## File Reference

| File                              | Purpose                                                         |
| --------------------------------- | --------------------------------------------------------------- |
| `AGENTS.md`                       | AI identity, load order, multi-agent rules, behavior guidelines |
| `PROTOCOL.md`                     | Exact triggers and rules for every file update                  |
| `init.sh`                         | Scaffold `.ai/` on Linux/macOS                                  |
| `init.ps1`                        | Scaffold `.ai/` on Windows                                      |
| `bootstrap/BOOTSTRAP.md`          | 5-phase project initialization protocol                         |
| `templates/PROJECT.md`            | Project goal, stack, architecture, constraints                  |
| `templates/SESSION.md`            | Current session state                                           |
| `templates/COORDINATOR.md`        | Multi-agent coordination                                        |
| `templates/engineering-memory.md` | Patterns, gotchas, fragile areas                                |
| `templates/rework-prevention.md`  | Mistakes and prevention rules                                   |
| `templates/decisions/`            | 6 decision log templates                                        |
| `docs/api-dod-checklist.md`       | API quality gate                                                |
| `docs/ui-dod-checklist.md`        | UI quality gate                                                 |

---

## License

MIT — see [LICENSE](LICENSE)

---

_Built for developers who want their AI to think before it acts._

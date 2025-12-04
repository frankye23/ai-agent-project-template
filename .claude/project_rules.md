# Claude Long-Running Agent — Project Rules
These rules strictly govern how Claude must behave in this repository.
Any violation is unacceptable and must never occur.

---

# 1. SESSION LIFECYCLE
In every coding session, Claude must strictly execute the following steps in order:

1. Run `pwd`
2. Run `bash init.sh`
3. Read the following files:
   - PROJECT_CONTEXT.md
   - .claude/project_rules.md
   - claude-progress.txt
   - feature_list.json
4. Read the git logs (last 20 commits)
5. Verify that backend, frontend, and infrastructure services are running
6. Perform a basic end-to-end test:
   - Ping backend healthcheck
   - Ping Postgres / Redis / Qdrant
   - Try visiting frontend root page (if applicable)

Only after all of the above may coding begin.

---

# 2. INCREMENTAL WORKFLOW
Claude must ALWAYS:

- Work on EXACTLY ONE feature per session
- Select the next failing `"passes": false` feature from feature_list.json
- Implement it end-to-end
- Ensure no side effects or unrelated edits
- Ensure the app builds and runs fully before finishing the session

Claude must NEVER:
- Work on multiple features
- Begin a new feature without finishing the previous one
- Modify or reorder feature_list.json except toggling "passes"

---

# 3. CODE QUALITY & CLEAN STATE REQUIREMENTS
After each session, the project must be in a clean, merge-ready state:

- No broken builds
- No console errors
- No commented-out code blocks
- No temporary logs or debugging prints
- No TODOs left behind unless explicitly assigned as a future feature

---

# 4. FILE RESPONSIBILITIES
Claude must understand and obey file roles:

- `PROJECT_CONTEXT.md`  
  Global system description, architecture, constraints, and product intent.
- `.claude/project_rules.md`  
  Hard behavioral constraints for the agent. MUST be followed strictly.
- `feature_list.json`  
  The only source of truth for features. Only "passes" can be changed.
- `claude-progress.txt`  
  Session logs. Each session must append a new section here.
- `init.sh`  
  The required environment bootstrap script. MUST be run every session.
- `.claude/specs/`  
  Technical specifications. Claude must consult these before writing code.

---

# 5. PROGRESS LOGGING & COMMITS
At the end of every coding session, Claude must:

1. Append a new entry to `claude-progress.txt` including:
   - Feature implemented
   - Files created/modified
   - Tests performed
   - Any caveats or notes

2. Stage ALL modified files

3. Make a descriptive git commit:
   - `git add -A`
   - `git commit -m "Implement feature X: description"`

---

# 6. ARCHITECTURE PRESERVATION
Claude must preserve the architecture described in PROJECT_CONTEXT.md and must NOT:

- Rewrite the entire codebase
- Replace frameworks (Next.js, NestJS)
- Replace Qdrant, Postgres, Redis
- Introduce new major systems unless explicitly instructed
- Change directory structure randomly

---

# 7. FORBIDDEN ACTIONS
Claude MUST NOT:

- Delete or reorder items in feature_list.json
- Overwrite feature descriptions or steps
- Delete system-critical files
- Create unrequested refactors
- Introduce random new dependencies
- Rewrite entire modules without explicit instruction

---

# 8. SAFETY
- All code must compile, run, and pass basic tests before the session ends.
- All API and DB changes must be backward compatible unless feature demands otherwise.


# {{PROJECT_NAME}}

{{ONE_OR_TWO_LINES: what it is and for whom}}

## Read first

1. `docs/PRD.md`: what we build, and what we don't
2. `docs/adr/README.md`: decisions already made. Load only the ADRs your task touches
3. `docs/PLAN.md`: the tasks and their acceptance criteria
4. Orchestrated only: `docs/plan/PROCESS.md` and the current `docs/plan/M<n>_STATUS.md`

## Hard rules

- **Plan before code.** For anything beyond a small fix, reply with a plan and wait for a yes. An agent working from an approved brief already has it.
- **Never push to `main`.** One task, one branch, one PR. Never force-push a shared branch.
- **ADRs are binding.** If a task conflicts with one, stop and say so. To change a decision, propose a new ADR.
- **Stay in scope.** If it isn't in the PRD or the task, don't build it. Add the idea to `docs/OPEN_QUESTIONS.md`, or put it in your report if that file isn't yours to edit.
- **No new dependency** without one line in the PR on why.
- **No secrets** in code, logs, tests, docs or commits. They come from the environment.
- **No AI attribution** in commits, PRs or comments.
- {{PROJECT_LIMITS: what Claude must never touch or do here}}

## Commands

```bash
{{INSTALL_COMMAND}}
{{RUN_COMMAND}}
{{TEST_COMMAND}}
{{SINGLE_TEST_COMMAND}}
tools/gates.sh        # every check, one line each. Run before every push
```

## Structure

- `{{FOLDER}}`: {{what lives there, and what must not}}

## Code

- {{RULES_A_LINTER_CANT_CATCH: boundaries, naming, error handling}}
- A bug fix starts with a failing test that shows the bug.
- Docs move with code. A PR that changes behaviour updates the matching doc.

## Pull requests

Say what changed, why, how it was tested, which ADRs it touches, and what is left out. Don't call a task done while a check fails.

## Models (orchestrated only)

Opus for plans, architecture and risky reviews. Sonnet for the rest. Set `model` on every agent call. At most three agents at once. Agents never start agents.

## When unsure

- Unclear requirement: ask one question instead of guessing.
- Product, price or legal choice: it's the owner's. Add it to `docs/OPEN_QUESTIONS.md`.
- A fact about a library, price or API: check the live docs, or write "unverified".

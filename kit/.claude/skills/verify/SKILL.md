---
name: verify
description: Run this project's checks and report the result. Use after any code change, before every commit or PR, and when asked to test or verify.
---

# Verify

1. Run `tools/gates.sh`. Use `tools/gates.sh --only <name>` while fixing one check, then run them all again.
2. If the change is visible, run the app and look at it: {{HOW_TO_SEE_IT}}.
3. Go through the task's acceptance criteria one by one.

Stop at the first real failure, fix it, and start again from step 1.

Never skip, disable or loosen a check to get a pass. If a check is wrong, say so and fix the check in its own commit.

Report what ran, what passed, what failed, and what you couldn't check.

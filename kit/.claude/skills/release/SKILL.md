---
name: release
description: Prepare a release with version, changelog, full checks, build and tag. Run by the owner only. Never publishes.
disable-model-invocation: true
argument-hint: "[version, e.g. 1.2.0]"
---

# Release $ARGUMENTS

1. Stop if the working tree is dirty, the branch isn't up to date, or the version isn't valid.
2. Set the version in {{VERSION_FILES}}.
3. Add a changelog entry in the user's language: what they can do now, what is fixed, what they must do.
4. Run the `verify` skill in full.
5. Build with {{BUILD_COMMAND}} and look inside the result: no tests, no docs, no `.claude/`, no secrets.
6. Install the built version somewhere clean and try the main flow.
7. Commit and tag locally.
8. Stop. Give the owner the exact commands to push and publish.

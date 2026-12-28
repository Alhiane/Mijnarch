---
name: kickoff
description: Start a new project from an idea. Writes the PRD, the first ADRs and the plan with the owner, then stops for approval before any code.
disable-model-invocation: true
argument-hint: "[the idea in a few lines]"
---

# Kickoff

The idea: $ARGUMENTS

No code in this session until step 5 is approved.

## 1. Understand it

Ask everything you need in one message, each question with a recommended answer: who it's for, the one thing it must do well, what is out of scope, fixed choices (stack, hosting, budget, dates), and what would make v1 a success.

## 2. Write `docs/PRD.md`

Short. Scope in three columns: v1, later, not planned. Success as things that can be checked.

## 3. Write the first ADRs

One for each decision that is hard to undo: stack, data model, auth, hosting, payments, outside services. Give two options at least, and recommend one. Status is "Proposed" until the owner agrees.

If a choice depends on something unknown, plan a small throwaway test for it before the tasks that need it.

## 4. Write `docs/PLAN.md`

Tasks in build order, each the size of one PR, with acceptance criteria that can be tested. The first task is a skeleton that runs, with its tests and CI. List the owner's own tasks apart, with the date each one is needed.

## 5. Stop

Show the owner the scope, the decisions and the first five tasks. Record their answers word for word, with the date. Wait for a yes.

## 6. After the yes

Set the ADRs to "Accepted", fill in `CLAUDE.md`, and start the first task on a branch.

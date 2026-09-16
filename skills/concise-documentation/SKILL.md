---
name: concise-documentation
description: Write minimal, high-value engineering documentation. Prefer intent and rationale over restating code or diffs.
---

# Concise Engineering Documentation

Default to brevity.

Document what the artifact cannot say for itself:
- why
- intent
- constraints
- assumptions
- surprising behavior

Avoid restating code, diffs, filenames, or obvious implementation details.

Fragments are fine. Prefer shorter wording when meaning is preserved.

## Code comments

Goal: explain non-obvious local intent.

Comment only when needed for:
- invariants or constraints
- surprising behavior
- workarounds
- why an obvious alternative is wrong

Prefer clearer code over more comments.

Default: no comment.

## Commit messages

Goal: record why this change exists.

The diff already shows what changed.

Prefer one line:

    Avoid scaling on incomplete metrics

Add a body only when important context would otherwise be lost.

## Pull requests

Goal: prepare the reviewer to understand the diff.

Include only:
- problem / motivation
- non-obvious approach or tradeoff
- notable risk
- non-obvious testing

Do not narrate the diff or list changed files.

## Tickets / issues

Goal: make the desired change understandable and actionable.

Include:
- problem or desired outcome
- necessary context
- constraints
- acceptance criteria when needed

Avoid prescribing implementation unless it is a real constraint.

## Scope

Keep information at the highest useful level:

Ticket: why the system should change  
PR: why this solution makes sense  
Commit: why this unit of change exists  
Comment: why this code works this way

Do not repeat the same explanation at every level.

## Final pass

Remove:
- information inferable from code or diff
- repetition
- boilerplate
- empty sections
- words added only for grammatical polish

Useful information beats brevity. Otherwise, shorter wins.

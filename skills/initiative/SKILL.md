---
name: initiative
description: Start a new initiative directory under docs/initiatives/, or mark an existing one complete. Use when beginning a large piece of work that will have intent, a plan and a handover spanning more than one commit, or when such work finishes.
---

# Initiatives

`docs/initiatives/README.md` is the authority on the convention — read it first.
This skill just automates the two moments it describes.

## Starting one

1. `ls docs/initiatives/` and take the next free number. Zero-padded to three
   digits, then a short slug: `003-restic-offsite`.
2. Create `docs/initiatives/NNN-slug/README.md` with:
   - an `# NNN — Title` heading
   - a `**Status:** In progress — started YYYY-MM-DD` line (absolute dates
     always; these documents outlive the conversation that produced them)
   - two or three sentences on what the work is and why it is being done
   - a `## Read in this order` list, grown as documents are added
3. Add a row to the table in `docs/initiatives/README.md`.

Write the substantive documents as the work demands them rather than
scaffolding empty files up front. 001 ended up with three — the intent and end
state, the implementation plan, and a handover — but that shape was earned, not
planned.

While the status is In progress the documents are **living**: correct them in
place as you learn things, so they describe reality rather than what was
believed at the start.

## Finishing one

1. Flip the README's `Status:` to `Complete` with the date.
2. Record anything still outstanding under an `## Outstanding` heading — checks
   nobody has run yet belong here, not in a status line that claims done.
3. Update the row in `docs/initiatives/README.md`.
4. **Do not move the directory.** Completed initiatives are frozen in place.
   Code comments across roles, playbooks, host_vars and scripts cite these
   documents by path and nothing verifies those citations, so relocating a
   finished initiative makes them quietly wrong. If the design later changes,
   start a new numbered initiative that supersedes this one instead of
   rewriting what happened.

## When adding a document to an existing initiative

Put it in the initiative directory, add it to the README's reading order with a
one-line note on what it is for, and link to siblings by bare filename so the
links survive. Generated artefacts and the scripts that generate them belong in
the initiative too — lift a generator out to `script/` only once a second
initiative genuinely needs it.

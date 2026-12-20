# agent-skills

Agent skills, one per `skills/<name>/`, following the
[Agent Skills](https://agentskills.io/specification) layout.

## Install with `gh`

Needs a GitHub CLI with the `gh skill` command (in preview; check with
`gh skill --help`).

List the available skills:

```sh
gh skill install johntrimble/agent-skills
```

Install one, or all, for Claude Code in your home directory:

```sh
gh skill install johntrimble/agent-skills concise-responses --agent claude-code --scope user
gh skill install johntrimble/agent-skills --all --agent claude-code --scope user
```

- `--scope` defaults to `project` (the current git repo); use `user` to make a
  skill available everywhere.
- `--agent` picks the host (`claude-code`, `codex`, `cursor`, …; see
  `gh skill install --help`). Run without it interactively to be prompted;
  non-interactively it defaults to `github-copilot`.
- Pin a version with `<skill>@<tag-or-sha>` or `--pin <ref>`. Unpinned installs
  use the latest release, or `main` if there are none.

`gh` records the source in each installed `SKILL.md`, so later:

```sh
gh skill list                 # what's installed
gh skill update --dry-run     # what has changed upstream
gh skill update --all         # pull the changes
```

`update` overwrites local edits to installed skill files.

## Install from a clone

To track a checkout instead, clone the repo and run `./install.sh`. It
symlinks every skill into `~/.claude/skills/` and `~/.agents/skills/`, so a
`git pull` updates them. Don't mix this with `gh skill install` for the same
skill: both use the same directories.

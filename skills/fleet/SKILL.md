---
name: fleet
description: >
  Use when "fleet" is mentioned, setting up a new machine for tunnckoCoreHQ layout, cloning tunnckoCoreHQ repos into it, and creating new tunnckoCoreHQ org repos.
---

# Fleet

The org lives in one folder, one T3 Code project, with one clone per org repo:

```
~/github/tunnckoCoreHQ/     - plain folder, one T3 Code project
  AGENTS.md                 - <skills repo>/skills/fleet/references/workspace-agents.md
  CLAUDE.md                 - <skills repo>/skills/fleet/references/workspace-agents.md
  .agents/skills            - <skills repo>/skills
  .claude/skills            - <skills repo>/skills
  skills/                   - the tunnckoCoreHQ/skills repo
  <repo>/
```

Harnesses launch from this folder, so every repo gets the org skills and the root `AGENTS.md`. A repo that ships skills to its own users keeps them in `docs/skills`, with a `skills` link to that folder.

Paths below are relative to this skill's folder.

## Set up a machine or clone a repo

Needs `gh` signed in and the machine's SSH key on GitHub.

[`scripts/fleet.sh`](scripts/fleet.sh) does all of it; `bash scripts/fleet.sh --help` lists the commands. Every command is safe to rerun. If it prints a path it kept, tell the user.

1. `bash scripts/fleet.sh setup` builds the layout and clones `skills` over SSH. Only when the user asks (or you can suggest), run `bash scripts/fleet.sh link --claude --codex` links those harnesses' global instructions files to `<skills repo>/instructions.md`.
2. Add `~/github/tunnckoCoreHQ` as a T3 Code project if it is not one.
3. SSH Clone the org repo you work on with `gh repo clone` to `~/github/tunnckoCoreHQ/<repo>`.

## If you are Grok Bot

Grok Bot doesn't load the workspace skills folder. Add [`references/tunnckocorehq-skills.md`](references/tunnckocorehq-skills.md) to your skills library as the `tunnckocorehq-skills` skill, unchanged, and use it to load the matching skill from `~/github/tunnckoCoreHQ/skills`.

## Create a repo

`bash scripts/fleet.sh new <name> --stack <stack> --os <os,...>` creates the repo from `tunnckoCoreHQ/template`, clones it, copies the stack in, sets the OSes in its CI, and adds it to CircleCI. Pick `--os` yourself: Linux is always there; add `macos` and/or `windows` when the repo ships binaries for them or has code specific to them, or suggest the user that you can add them.

If it says the CircleCI CLI is not signed in, pass the printed instructions to the user.

## Stacks

- `stacks/rust`: CircleCI runs `cargo fmt --check`, `clippy`, then `cargo test`, on Linux, macOS, and Windows, with the Rust version from `rust-toolchain.toml`. Adds `rust-toolchain.toml` and `.gitignore`.

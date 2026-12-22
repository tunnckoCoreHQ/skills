---
name: fleet
description: >
  Use when "fleet" is mentioned, setting up a new machine for tunnckoCoreHQ layout, cloning tunnckoCoreHQ repos into it, creating new tunnckoCoreHQ org repos, or comparing and syncing the settings, rulesets, and CI of a repo with the org standard.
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

[`scripts/fleet.sh`](scripts/fleet.sh) does all of the work below; `bash scripts/fleet.sh --help` lists the commands. Paths are relative to this skill's folder. Every command is safe to rerun. If it prints a path it kept, tell the user. It needs `gh` signed in and the machine's SSH key on GitHub.

## Set up a machine or clone a repo

1. `bash scripts/fleet.sh setup` builds the layout and clones `skills` over SSH. Only when the user asks, `bash scripts/fleet.sh link --claude --codex` links those harnesses' global instructions files to `<skills repo>/instructions.md`.
2. Add `~/github/tunnckoCoreHQ` as a T3 Code project if it is not one.
3. SSH Clone the org repo you work on with `gh repo clone` to `~/github/tunnckoCoreHQ/<repo>`.

## Create a repo

`bash scripts/fleet.sh new <name> --stack <stack>` creates the repo from `tunnckoCoreHQ/template`, clones it, adds the stack, pushes it to the default branch, and applies the standard. Depot CI has access to every org repo, so there is nothing to connect.

| Stack | On a PR and in the queue | On `master` |
| --- | --- | --- |
| `rust` | `check`, `test` | `check`, `test`, build, nightly, and release or publish |
| `typescript` | `check`, `test` | `check`, `test`, build, nightly deploy, release, production deploy, `verify` |

- **Every stack also gets [`hold.yml`](stacks/all/.depot/workflows/hold.yml).** It makes the label `do not merge` block a PR.
- **Both stacks run on Linux only.** When the repo ships binaries for macOS or has code specific to it, suggest a job for it.
- **A TypeScript repo that deploys** adds the scripts `deploy:nightly`, `deploy:production`, and `verify` to its `package.json`, and the jobs `preview` and `verify` to `ci.yml`. Take those jobs from `triad-auth`. Require both. A job for screenshots, such as `verify-ui`, stays optional.
- **For an existing folder,** `bash scripts/fleet.sh stack <dir> <stack>` copies the stack in and keeps the files that are there.

## Bring a repo to the standard

The standard is every setting in [`standard/repo.json`](standard/repo.json) and every rule in [`standard/ruleset.json`](standard/ruleset.json). It requires `check`, `test`, and the label job. Anything more is up to the repo, and `sync` keeps it.

1. `bash scripts/fleet.sh sync <repo>...` prints the differences and changes nothing.
2. **Land the `file` lines first,** in a PR to that repo. A required check that no workflow reports blocks every PR, so `--apply` refuses to run before that.
3. **Before you apply,** show the user the differences, unless they already asked for the change. `bash scripts/fleet.sh sync <repo> --apply` writes the settings, the label, and the ruleset. Run `sync` again and expect `matches the standard`.

A repo without Depot CI, such as `skills`, gets the same settings and rules without the required checks and the queue.

The standard has no bypass, also not for admins. In an emergency, the user edits the ruleset.

## If you are Grok Bot

Grok Bot doesn't load the workspace skills folder. Add [`references/tunnckocorehq-skills.md`](references/tunnckocorehq-skills.md) to your skills library as the `tunnckocorehq-skills` skill, unchanged, and use it to load the matching skill from `~/github/tunnckoCoreHQ/skills`.

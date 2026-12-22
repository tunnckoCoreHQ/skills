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

`bash scripts/fleet.sh new <name> --stack <rust|typescript> --description "<one sentence>"` creates the repo from [tunnckoCoreHQ/template](https://github.com/tunnckoCoreHQ/template), clones it, and applies the standard. Every repo gets the same base: the site, the docs, and the workflows `ci`, `preview`, `release`, and `hold`. The stack adds its checks, its build, and its packages. Add `--app` only when the user asks for an app that people sign in to or use. It adds `app/`, its deploys, and the check `verify`. Depot CI has access to every org repo, so there is nothing to connect.

The template owns everything the repo starts with. To change that, change the template.

1. Run the command, and expect `applied` as its last line.
2. Tell the user which secrets to add. The new repo's `lat.md` has them with their commands: `website.md` for the site, `release.md` for the packages, and `app.md` for an app. These come first, because without them the repo ships nothing. Every repo also needs `OLSTENLARCK_HQ_PAT`, for the branch `master` only: the release job approves the release PR with it as `olstenlarck`.
3. Give the user these two commands for the Cloudflare token. Each one asks for the value, and both take the same one. Depot then gives the token to `master` and to the workflow `preview.yml`, and to nothing else, so no other workflow of a pull request can read it.

   ```sh
   depot ci secrets set CLOUDFLARE_API_TOKEN <name> --repo tunnckoCoreHQ/<name> --branch master
   depot ci secrets set CLOUDFLARE_API_TOKEN <name>-preview --repo tunnckoCoreHQ/<name> --workflow preview.yml
   ```

   `depot ci secrets list --repo tunnckoCoreHQ/<name>` then shows exactly these two variants of it. A variant without `--branch` or `--workflow` goes to every workflow. Remove it with `depot ci secrets remove CLOUDFLARE_API_TOKEN --variant <variant>`, because the command without `--variant` removes the token of every repo.
4. When the repo ships binaries for macOS or has code specific to it, suggest a job for it. The stacks run on Linux only.

For an existing folder, `bash scripts/fleet.sh stack <dir> <stack> "<one sentence>" [--app]` copies the files in and keeps the files that are there.

## Bring a repo to the standard

The standard is every setting in [`standard/repo.json`](standard/repo.json) and every rule in [`standard/ruleset.json`](standard/ruleset.json). It requires `ci / check`, `ci / test`, and `hold / label`, and also `ci / verify` when `ci.yml` has that job. A preview, a site job, and a docs job are never required. Depot CI names a check `<workflow> / <job>`, and all names are lowercase. Anything more is up to the repo, and `sync` keeps it.

A release PR runs no checks, on the PR and in the queue, but each required check must still report there, as skipped or passed, under its exact name. A skipped matrix job does not report the names of its parts, so a repo that requires them needs a job that does.

1. `bash scripts/fleet.sh sync <repo>...` prints the differences and changes nothing.
2. **Land the `file` lines first,** in a PR to that repo. A required check that no workflow reports blocks every PR, so `--apply` refuses to run before that.
3. **Before you apply,** show the user the differences, unless they already asked for the change. `bash scripts/fleet.sh sync <repo> --apply` writes the settings, the label, and the ruleset. Run `sync` again and expect `matches the standard`.

The repos `skills` and `template` get the settings and no ruleset, by the user's decision. Any other repo without Depot CI gets the settings and rules without the required checks and the queue.

The standard has no bypass, also not for admins. In an emergency, the user edits the ruleset.

## If you are Grok Bot

Grok Bot doesn't load the workspace skills folder. Add [`references/tunnckocorehq-skills.md`](references/tunnckocorehq-skills.md) to your skills library as the `tunnckocorehq-skills` skill, unchanged, and use it to load the matching skill from `~/github/tunnckoCoreHQ/skills`.

# skills

Agent skills for the tunnckoCoreHQ repos. Works with Claude Code, Codex, and any agent that reads `.agents/skills`.

## Install

```sh
bunx skills add tunnckoCoreHQ/skills
```

## Use across the org

The `fleet` skill sets up the org layout on a machine: one root folder with a clone per repo, and the skills linked from this repo. It also creates new repos and brings the settings of a repo to the org standard. See [skills/fleet](skills/fleet/SKILL.md).

## Layout

Each skill is a folder with a `SKILL.md`, one level under `skills/`. Do not nest skills in category folders: Claude Code reads only one level. Text that only some tasks need goes into the skill's `references/`.

## Workflow

The user talks in one `main-thread`. It launches a thread for each problem, and each thread runs `full-send`: change, proof, `file-pr`, approval by the other account, `babysit-pr`, merge. `full-stop` is the same run with a label that holds the PR.

## Skills

| Skill | Use it to |
| --- | --- |
| [main-thread](skills/main-thread/SKILL.md) | Coordinate all work from one thread that launches and follows the others. |
| [full-send](skills/full-send/SKILL.md) | Take work from its current state to a merged PR. |
| [full-stop](skills/full-stop/SKILL.md) | Do the same, and hold the PR with the label `do not merge`. |
| [file-pr](skills/file-pr/SKILL.md) | File a pull request and turn on auto-merge. |
| [babysit-pr](skills/babysit-pr/SKILL.md) | Monitor, fix, and finish an open pull request. |
| [takeover](skills/takeover/SKILL.md) | Take over a pull request or issue. |
| [catch-up](skills/catch-up/SKILL.md) | Get back into an old thread, or close it out when the work is no longer needed. |
| [review](skills/review/SKILL.md) | Review a change with another model, in one pass or in rounds. |
| [full-comms](skills/full-comms/SKILL.md) | Write PR titles, bodies, comments, and review replies on GitHub. |
| [fleet](skills/fleet/SKILL.md) | Set up the org layout on a machine, start new repos, and sync repo settings with the standard. |
| [working-on-code](skills/working-on-code/SKILL.md) | Follow the rules for writing, testing, and reviewing code, with references for TypeScript and tests. |
| [blood](skills/blood/SKILL.md) | Write, test, and ship code in the Blood language. Copied from [anomalyco/blood](https://github.com/anomalyco/blood/tree/a486514f175a3648b4a1977352c13ca9ca8940b0/skills/blood). |
| [improve-codebase](skills/improve-codebase/SKILL.md) | Find deepening opportunities and report them, or design one deep module. |
| [full-docs](skills/full-docs/SKILL.md) | Write and update a repo's docs, glossary, and ADRs. |
| [blast-radius](skills/blast-radius/SKILL.md) | Find what a change could break beyond the diff, and prove it is safe. |
| [no-comments](skills/no-comments/SKILL.md) | Run comment-sicko and fix the accepted findings. |
| [comment-sicko](skills/comment-sicko/SKILL.md) | Find comments and workaround code to delete. |
| [hill-climb](skills/hill-climb/SKILL.md) | Reach a goal that a command can score, in small kept-or-reverted steps. |
| [principle-encode-lessons-in-structure](skills/principle-encode-lessons-in-structure/SKILL.md) | Turn a repeated instruction into a lint, check, or script. |
| [principle-fix-root-causes](skills/principle-fix-root-causes/SKILL.md) | Fix a bug where the system first went wrong. |
| [principle-prove-it-works](skills/principle-prove-it-works/SKILL.md) | Check the real result before calling a task done. |
| [principle-redesign-from-first-principles](skills/principle-redesign-from-first-principles/SKILL.md) | Fit a new requirement into an existing design. |
| [unslop](skills/unslop/SKILL.md) | Cut AI tells from any writing. |
| [writing-for-agents](skills/writing-for-agents/SKILL.md) | Write skills, prompts, and agent instruction files. |
| [erotica-craft](skills/erotica-craft/SKILL.md) | Write intimate scenes between adult characters. |

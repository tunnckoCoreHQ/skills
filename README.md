# skills

Agent skills for the tunnckoCoreHQ repos. Works with Claude Code, Codex, and any agent that reads `.agents/skills`.

## Install

```sh
bunx skills add tunnckoCoreHQ/skills
```

## Use across the org

The `fleet` skill sets up the org layout on a machine: one root folder with a clone per repo, skills linked from this repo, and `instructions.md` as every harness's global instructions file. See [skills/fleet](skills/fleet/SKILL.md).

## Layout

Each skill is a folder with a `SKILL.md`, one level under `skills/`. Do not nest skills in category folders: Claude Code reads only one level.

## Skills

| Skill | Use it to |
| --- | --- |
| [babysit-pr](skills/babysit-pr/SKILL.md) | Monitor, fix, and finish an open pull request. |
| [blast-radius](skills/blast-radius/SKILL.md) | Find what a change could break beyond the diff, and prove it is safe. |
| [catch-up](skills/catch-up/SKILL.md) | Get back into an old thread, or close it out when the work is no longer needed. |
| [clean-code-style](skills/clean-code-style/SKILL.md) | Write and review code in the preferred style. |
| [code-review](skills/code-review/SKILL.md) | Review changes since a commit, branch, or tag against the repo's standards and the spec. |
| [codebase-design](skills/codebase-design/SKILL.md) | Design deep modules and their interfaces. |
| [comment-sicko](skills/comment-sicko/SKILL.md) | Find comments and workaround code to delete. |
| [domain-modeling](skills/domain-modeling/SKILL.md) | Keep a glossary and ADRs for the project's domain. |
| [file-pr](skills/file-pr/SKILL.md) | File a pull request. |
| [fleet](skills/fleet/SKILL.md) | Set up the org layout on a machine, clone repos, and start new ones. |
| [full-comms](skills/full-comms/SKILL.md) | Write PR titles, bodies, comments, and review replies on GitHub. |
| [full-docs](skills/full-docs/SKILL.md) | Write and update a repo's docs, glossary, and ADRs. |
| [full-send](skills/full-send/SKILL.md) | Ship a change through to merge. |
| [full-stop](skills/full-stop/SKILL.md) | Stop and wrap up the current work. |
| [git-and-github](skills/git-and-github/SKILL.md) | Follow the git and GitHub rules, and write on GitHub. |
| [hill-climb](skills/hill-climb/SKILL.md) | Reach a goal that a command can score, in small kept-or-reverted steps. |
| [improve-codebase](skills/improve-codebase/SKILL.md) | Find deepening opportunities and report them. |
| [no-comments](skills/no-comments/SKILL.md) | Run comment-sicko and fix the accepted findings. |
| [principle-encode-lessons-in-structure](skills/principle-encode-lessons-in-structure/SKILL.md) | Turn a repeated instruction into a lint, check, or script. |
| [principle-fix-root-causes](skills/principle-fix-root-causes/SKILL.md) | Fix a bug where the system first went wrong. |
| [principle-prove-it-works](skills/principle-prove-it-works/SKILL.md) | Check the real result before calling a task done. |
| [principle-redesign-from-first-principles](skills/principle-redesign-from-first-principles/SKILL.md) | Fit a new requirement into an existing design. |
| [review-loop](skills/review-loop/SKILL.md) | Review and fix a change in rounds until it is clean. |
| [show-me-your-work](skills/show-me-your-work/SKILL.md) | Keep a decision log for long or unattended work. |
| [takeover](skills/takeover/SKILL.md) | Take over a pull request or issue. |
| [tdd](skills/tdd/SKILL.md) | Build features and fix bugs test-first. |
| [typescript-best-practices](skills/typescript-best-practices/SKILL.md) | Write TypeScript that follows these practices. |
| [unslop](skills/unslop/SKILL.md) | Cut AI tells from any writing. |
| [working-on-code](skills/working-on-code/SKILL.md) | Follow the rules for writing and reviewing code. |
| [writing-for-agents](skills/writing-for-agents/SKILL.md) | Write skills, prompts, and agent instruction files. |

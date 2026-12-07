# skills

Agent skills for the tunnckoCoreHQ repos. Works with Claude Code, Codex, and any agent that reads `.agents/skills`.

## Install

```sh
bunx skills add tunnckoCoreHQ/skills
```

## Use across the org

Clone this repo next to the other org repos, then link it as the skills folder for every agent:

```
~/github/tunnckoCoreHQ/
  skills/                      # this repo
  .agents/skills -> ~/github/tunnckoCoreHQ/skills/skills
  .claude/skills -> ~/github/tunnckoCoreHQ/skills/skills
  <other repos>/
```

```sh
cd ~/github/tunnckoCoreHQ
mkdir -p .agents .claude
ln -s ~/github/tunnckoCoreHQ/skills/skills .agents/skills
ln -s ~/github/tunnckoCoreHQ/skills/skills .claude/skills
```

Open `~/github/tunnckoCoreHQ` as one project, and every agent in it loads these skills.

## Layout

Each skill is a folder with a `SKILL.md`, one level under `skills/`. Do not nest skills in category folders: Claude Code reads only one level.

## Skills

| Skill | Use it to |
| --- | --- |
| babysit-pr | Monitor, fix, and finish an open pull request. |
| code-review | Review changes since a commit, branch, or tag against the repo's standards and the spec. |
| codebase-design | Design deep modules and their interfaces. |
| comment-sicko | Find comments and workaround code to delete. |
| domain-modeling | Keep a glossary and ADRs for the project's domain. |
| file-pr | File a pull request. |
| full-comms | Write PR titles, bodies, comments, and review replies on GitHub. |
| full-docs | Write and update a repo's docs, glossary, and ADRs. |
| full-send | Ship a change through to merge. |
| full-stop | Stop and wrap up the current work. |
| hill-climb | Reach a goal that a command can score, in small kept-or-reverted steps. |
| improve-codebase | Find deepening opportunities and report them. |
| no-comments | Run comment-sicko and fix the accepted findings. |
| principle-encode-lessons-in-structure | Turn a repeated instruction into a lint, check, or script. |
| principle-fix-root-causes | Fix a bug where the system first went wrong. |
| principle-prove-it-works | Check the real result before calling a task done. |
| principle-redesign-from-first-principles | Fit a new requirement into an existing design. |
| review-loop | Review and fix a change in rounds until it is clean. |
| show-me-your-work | Keep a decision log for long or unattended work. |
| takeover | Take over a pull request or issue. |
| tdd | Build features and fix bugs test-first. |
| typescript-best-practices | Write TypeScript that follows these practices. |
| unslop | Cut AI tells from any writing. |
| writing-for-agents | Write skills, prompts, and agent instruction files. |

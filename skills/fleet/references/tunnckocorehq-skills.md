---
name: tunnckocorehq-skills
description: >-
  Use before any coding, repo, PR or GitHub work for Joe in tunnckoCoreHQ repos,
  and whenever he names one of the skills below, to load the matching skill from
  the tunnckoCoreHQ/skills repo.
---
# tunnckoCoreHQ skills

The source of truth is the clone at `~/github/tunnckoCoreHQ/skills` (SSH only). Never copy these skills into the library. Indexed at commit `ee51f8b`.

## How to use
1. Read `~/github/tunnckoCoreHQ/skills/instructions.md` once per session and follow it.
2. Pick every skill below whose "use when" fits the task, read its whole `skills/<name>/SKILL.md`, and follow it, using paths relative to that skill's folder.
3. Never edit the skills repo unless Joe asks.

## Keeping this index current
Don't rescan on every use. When you pull the skills repo (or Joe says it changed), compare its HEAD with the indexed commit above. Only if they differ, run `git diff --name-status <indexed>..HEAD -- 'skills/*/SKILL.md'`, then add, drop or reword only the rows that changed, bump the commit, and save this skill.

## Skills
| Skill | Use when |
|---|---|
| babysit-pr | Monitor, fix and finish an open PR; "monitor/watch/babysit a PR" |
| blast-radius | What a change could break beyond the diff, proven by running code |
| catch-up | "catch up" or "catch me up" on an old thread |
| clean-code-style | Writing, refactoring or reviewing code (phases, whitespace, early returns) |
| code-review | Review since a commit/branch/tag on Standards and Spec |
| codebase-design | Designing deep modules, seams, testability |
| comment-sicko | Deranged comment-hater that deletes workaround comments |
| domain-modeling | Domain terms, GLOSSARY.md, ADRs |
| erotica-craft | Writing or revising intimate, sensual or erotic scenes between adults (POV, pacing, tension, sensory language, Threshold & Handoff rule) |
| file-pr | File, open or create a PR |
| fleet | "fleet", machine setup, cloning or creating org repos |
| full-comms | Writing any PR title, body, comment or review reply |
| full-docs | Agent and people docs, glossary, ADRs, `api.md`; not READMEs |
| full-send | Joe says "full send" |
| full-stop | Joe says "full stop" |
| git-and-github | Before any git or gh command and any GitHub interaction |
| hill-climb | Reach a goal a command can score, in small kept steps |
| improve-codebase | Scan for deepening opportunities, HTML report |
| no-comments | Run comment-sicko in a subagent and fix accepted findings |
| orckales | Oracle testing for Rust: pick the skill, command or reference doc |
| orckales-design | Write or change an oracle |
| orckales-evaluate-review | Evaluate a review of oracle work |
| orckales-explore | Explore Rust code, find bugs, propose an oracle |
| orckales-review | Review oracle work or a law change |
| orckales-setup | Set up or upgrade a Rust repo for Orckales |
| principle-encode-lessons-in-structure | The same instruction comes up twice: make it a lint, check or script |
| principle-fix-root-causes | Debugging: fix at the first point of failure |
| principle-prove-it-works | Before declaring done: verify the real artifact |
| principle-redesign-from-first-principles | Integrating a new requirement into a design |
| review-loop | "review loop" or "review loop with <model>" |
| show-me-your-work | Decision-trail TSV for long or unattended work |
| takeover | "takeover" or "take over" with a PR or issue |
| tdd | Test-first, red-green-refactor, integration tests |
| typescript-best-practices | Reading or editing .ts or .tsx |
| unslop | Cut AI tells from writing |
| why | Design rationale, regressions, postmortems |
| working-on-code | Before any code edit or code review |
| writing-for-agents | Editing skills, AGENTS.md or CLAUDE.md |

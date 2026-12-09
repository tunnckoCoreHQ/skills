## Organization

- A "workspace" means this T3Code project and plain non-git folder. A "project" means a repo holding one or more related project apps/packages/crates.
- For skills - always read the `~/github/tunnckoCoreHQ/skills` repo/folders/files.
- A repo may have its own `AGENTS.md` inside, read it after reading this file and the global instructions in `skills/instructions.md`.
- the `~/github/tunnckoCoreHQ` is a T3 Code multi-repo project. It is a plain folder, not a git repo, and every repo inside it is a clone of a repo in the tunnckoCoreHQ GitHub org.
- The `tunnckoCoreHQ` org is run by `olstenlarck` and `tunnckoCore` github accounts.
- Each repo has its own history, branches, and PRs. Run git commands inside the repo you are changing, never in the root folder.
- One change across several repos means one PR per repo, on the same branch name.
- The `skills` repo ([tunnckoCoreHQ/skills](https://github.com/tunnckoCoreHQ/skills)) is the only source of truth for skills. The `.agents/skills` and `.claude/skills` in this root are relative symlinks to `skills/skills`.
- To change a skill, edit it in the `skills` repo and commit it there. Do not update skills unless user asked. Each skill is standard Agent Skills.
- the `CLAUDE.md` and `.claude/skills` dir are always symlinks to `AGENTS.md` and `.agents/skills` respecively.
- New org repos are cloned into this current folder, and T3 Code adds them to the project on its own automatically.
- For setting up a machine, cloning an org repo, or creating a new repo: use the `fleet` skill.

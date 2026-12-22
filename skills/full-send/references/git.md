# Git and GitHub

**Another Agent:** a Claude Code subagent from the `Agent` tool, a `Workflow` agent, a T3 Code child from `delegate_task`, or a thread started or messaged with `t3_thread_launch` or `t3_thread_send`.

- Read-only means read-only. No writes, commits, reverts, or publishing without clear permission. A task from **Another Agent** that asks for a commit, a push, or a PR is that permission. Clarify ambiguous or destructive Git requests and state the exact effect.
- "Revert" means undo a change, not `git revert`, unless the user says "revert commit".
- Refs to issues, prs and commits should be markdown links with a label; not full raw links.
- Always check and use the repo's default branch. When skill or script uses `main` or `master` do not trust it - check first and use what the actual repo default branch is. Prefer `master` for new repos.
- Sometimes `master` may be referred to as "nightly" (usually npm dist-tag, or github branch).
- Most of the times "staging" means "master/nightly". Production means "stable" branch, or "latest" npm dist-tag.
- SSH only, for both auth and signing.
- Check `gitswitch current` before any git/gh write. In the org repos, work as `tunnckoCore`. Elsewhere, the remote URL is the source which identity to use. When it is wrong, run `flock /tmp/gitswitch.lock gitswitch switch <account>`: the switch changes the account for every thread on the machine. If there is no `gitswitch`, use the logged in `gh`/`git` user. Never switch the account to approve a PR: the `approve` script of `full-send` acts as the other account without a switch.
- Never switch a remote to HTTPS, install a credential helper, run `gh auth setup-git`, or copy auth state.
- Clone external repos for research only with a stated source-level reason, into `~/repos`. A link is not a reason. The `tunnckoCoreHQ` repos go where the `fleet` skill puts them (`~/github/tunnckoCoreHQ` usually), nowhere else.
- One user request is one PR, even across many files or steps. Split only when the user wants separate PRs. A related thing, or a small tweak, that the user asks for while a PR is open goes into that PR. A new PR for it wastes time and money. Findings made while working go into the report, not into new PRs, unless the user asks.
- No PRs unless asked, never drafts. One concern per PR.
- Filing a PR: the `file-pr` skill.
- Babysitting or monitoring a PR: the `babysit-pr` skill.
- Any review, and "review loop": the `review` skill.
- "full send": the `full-send` skill. "full stop": the `full-stop` skill.
- Never approve, merge, or push to a release PR, the one that the release job opens from its own branch (`release/master` or `changeset-release/master`). Its merge ships prod, and only the user does that. The release job updates and approves it.
- `file-pr` turns on auto-merge for every PR. Never remove a `do not merge` label unless the user says so.
- Squash-merge PRs. Never create merge commits. A merge queue sets the method itself.
- screenshots go into the PR body or a comment through `--attach`, never into a branch.
- Everything you write on GitHub follows the `full-comms` skill.

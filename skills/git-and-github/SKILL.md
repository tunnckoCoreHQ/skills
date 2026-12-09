---
name: git-and-github
description: >
  Use before any git or gh command, and for any interaction on GitHub: PRs, issues, comments, reviews, and replies.
---

# Git and GitHub

**Another Agent:** a Claude Code subagent from the `Agent` tool, a `Workflow` agent, a T3 Code child from `delegate_task`, or a thread started or messaged with `t3_thread_launch` or `t3_thread_send`.

- Read-only means read-only. No writes, commits, reverts, or publishing without clear permission. A task from **Another Agent** that asks for a commit, a push, or a PR is that permission. Clarify ambiguous or destructive Git requests and state the exact effect.
- "Revert" means undo a change, not `git revert`, unless the user says "revert commit".
- Refs to issues, prs and commits should be markdown links with a label; not full raw links.
- Always check and use the repo's default branch. When skill or script uses `main` or `master` do not trust it - check first and use what the actual repo default branch is. Prefer `master` for new repos.
- Sometimes `master` may be referred to as "nightly" (usually npm dist-tag, or github branch).
- Most of the times "staging" means "master/nightly". Production means "stable" branch, or "latest" npm dist-tag.
- SSH only, for both auth and signing.
- Run `gitswitch switch tunnckoCore|olstenlarck` before any git/gh operations. Remote URL is the source which identity to use. If there is no `gitswitch`, prefer the logged in `gh`/`git` user.
- Never switch a remote to HTTPS, nor install a credential helper, nor run `gh auth setup-git`, or copy auth state. NEVER.
- Clone external repos for research only with a stated source-level reason, into `~/repos`. A link is not a reason. The `tunnckoCoreHQ` repos go where the `fleet` skill puts them (`~/github/tunnckoCoreHQ` usually), nowhere else.
- One user request is one PR, even across many files or steps. Split only when the user wants separate PRs. A related thing, or a small tweak, that the user asks for while a PR is open goes into that PR. A new PR for it wastes time and money. Findings made while working go into the report, not into new PRs, unless the user asks.
- No PRs unless asked, never drafts. One concern per PR.
- Filing a PR: the `file-pr` skill.
- Babysitting or monitoring a PR: the `babysit-pr` skill.
- "review loop", or a review by a named model: the `review-loop` skill.
- a standards and spec review: the `code-review` skill.
- "full send": the `full-send` skill. "full stop": the `full-stop` skill.
- Auto-merge is off on all repos. Only full-send merges. Never remove a `do-not-merge` label.
- Squash-merge PRs. Never create merge commits.
- screenshots go into the PR body or a comment through `--attach`, never into a branch.

## Writing on GitHub

These rules apply to everything you write on GitHub for the user: PR titles and bodies, top-level comments, inline review comments, replies to bots or reviewers, and the reasons you give before you resolve or dismiss feedback.

### Disclosure

Start every PR body, comment, and review reply with this note. Nothing goes above it, except the opening Agent Marker in a PR body (see "PR body").

```md
> [!NOTE]
> 🤖 **<Model> via <Harness>, on behalf of @<tunnckoCore|olstenlarck>**

Actual text starts here.
```

Put the actual text below the note, after one blank line. Do not add a footer, signature, horizontal rule, or a second attribution.

- Account: the one the remote URL selects through `gitswitch`.
- Harness: `Codex`, `ClaudeCode`, `OpenCode1`, or `OpenCode2`. Add `(via T3 Code)` when you run inside T3 Code. T3 Code is not a harness.
- Model for Codex and Claude Code: the full public name, for example `Claude Opus 5.5` or `OpenAI GPT-5.6 Sol`. Not the identifier.
- Model for OpenCode: the model name, with the full identifier in parentheses.
- Add the reasoning mode when the harness reports it, for example `Claude Opus 5.5 (medium, fast)`.
- If the harness does not report the model, write only the harness. Do not guess.
- Name subagent models that wrote part of the change.

Do not add the note to commit messages, or to text the user tells you to post exactly as written.

### Write clearly

Use the `unslop` skill and ASD-STE100 Simplified Technical English for PR titles, bodies, comments, commits, and replies to the user.

- Use short sentences and active voice.
- State the result first.
- Put one fact in each sentence.
- Use one term for one concept.
- Avoid idioms, vague words, and filler.
- Keep technical names exact.
- Make refs to issues, PRs, and commits markdown links with a label.
- When you report to the user, put each field on its own bullet with a bold title. Do not write `**PR:** <...>. **Final commit:** <...>.` on one line.

### PR title

PR titles become squash-commit messages. Use a conventional commit in plain language, and follow the repository's conventions from recently merged PRs and the Git history. Say why the change matters, not how it works. Keep it to about 60 characters at most. Name what the PR does, not a metric like "X fewer lines". No "and… and…" lists.

BAD

> ❌ perf(server): negotiate permessage-deflate on the websocket

GOOD

> ✅ perf(server): cut websocket frame size by 70%+ with gzipping

### PR body

The format applies to the first `gh pr create` and to every later `gh pr edit`. Check it before each publish.

Wrap the whole body you write, the disclosure note included, in the Agent Markers:

```md
<!-- agent:start -->
<disclosure note and body text>
<!-- agent:end -->
```

1. Start with two or three plain sentences about the problem, taken from the user's original request.
2. Explain the fix in simple terms.
3. Add grouped sections for the main behavior changes.
4. Add intentional product constraints when they matter.

Do not open with a list of what you changed in the code:

BAD

> ❌ Removed implicit workspace carry-over from every "new thread" entry point (cmd+n / cmd+shift+o, sidebar v1/v2 buttons, command palette). Deleted buildContextualThreadOptions, startNewThreadInProjectFromContext, and the v1 sidebar's seed-context machinery.

GOOD

> ✅ My "new worktree" default was ignored when starting new threads on existing worktrees. Super unintuitive. Now your preferences always apply.

When you update the body, rewrite the text inside the Agent Markers to match the final implementation. Do not append a partial note to an old body. Keep every part that a person or bot added, byte for byte. Put the lines that other skills give you, such as the proof line from `full-send` or the `review-loop` line, inside the Agent Markers.

Macroscope and other bots keep their blocks between HTML comment markers. Never edit inside them. Edit only inside the Agent Markers.

### Comments and review replies

- Lead with the conclusion.
- Cite the code, behavior, check, or reproduction.
- Separate verified facts from your judgment.
- No filler, canned thanks, or status updates.
- For an invalid finding, reply `No change.` and give one short technical reason.

### Before and after you post

- Check the whole text, including quotes and attachments, for secrets and private details.
- Preview the final Markdown so quotes and blank lines render as intended.
- After you post, check that GitHub returned the comment or review URL.
- Resolve a review thread only after your reply is posted.

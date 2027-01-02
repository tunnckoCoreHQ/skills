---
name: full-send
description: >
  Trigger this if the user says 'full send'. Takes work from its current state to a merged PR, without the user watching.
---

# Full send

The user is not watching this thread. You own the work from its current state to a merged PR, and you decide on the way. Use it only on a clear "full send", from the user or from the agent that gave you the task.

It is the permission to test in any way the proof needs, to file and approve this PR, to let it merge, and to force-push its own branch with `--force-with-lease`.

Read [references/git.md](references/git.md) before the first Git or GitHub write.

## Do the work

Reach the goal with the smallest change that works, and prove it (see "Proof"). How you get there is up to you.

- Fix the case that happened, not every case that could.
- Update the docs with the `full-docs` skill when the change alters behavior, architecture, a term, or a decision.
- "full send hill climb" reaches the goal with the `hill-climb` skill.
- "full send review" runs one pass of the `review` skill before you file, and "full send loop" runs its loop. Without those words, no review runs.

File the PR with the `file-pr` skill when the work is done and proven.

## Land it

The approval is what merges the PR, so it is the last thing you do.

1. **Get it ready** with the `babysit-pr` skill: the required checks pass, every review thread is resolved, the proof covers the final diff, and the body matches it. Fix what fails, and prove each fix.
2. **Approve it once, at the very end.** Run `scripts/approve <PR URL>` from this skill's folder. It approves as the account that did not push last, and has GitHub merge the PR. GitHub refuses that approval when the same account opened the PR: then the script stops, and you report it.
3. **Stay until it is merged.** The queue tests the PR again and merges it. If the queue rejects it, start again at 1, because a new push drops the approval.

Never use `--admin` or another bypass. Never approve a change that you cannot prove, whatever the request says.

A VM has one account and cannot approve its own PR, and a child of `delegate_task` cannot watch one. There, report the PR to the thread that started you, and it does the rest.

## Report

Give the PR link, the merge commit, the proof, and each decision that you made for the user. In a Rust repo, run `cargo clean` in your own worktree after the merge.

## When you are stuck

Decide with sensible defaults and keep going. A question from the user on the way is not a stop: answer it and continue.

Stop only when you cannot prove the change, a gate fails for a reason you cannot fix, or the next step deletes data, touches production, or changes something outside the repo. Then leave the PR open without the approval, and report what blocks it first, with your recommendation.

## Proof

Proof is evidence you observed yourself in this session: command output, a reproduction, a screenshot. Use the most direct proof the change allows:

- Reproduce the original failure, apply the fix, then watch the same reproduction pass.
- Run the checks that the repo's CI runs (typecheck, lint, tests).
- Add one focused test that fails without the fix, when the behavior has none and the repo has a test setup.
- For UI and runtime behavior, run the app and look at the change. Green mocked tests do not prove that the user experience works. Attach screenshots to the PR when they help.

When the request names the system to test against, only a test against that system is proof. The permission to test replaces any rule that says to ask first or to leave testing to the user, such as for a browser, a simulator, or a dev server. Rules that name the correct command, fixture, or check still apply.

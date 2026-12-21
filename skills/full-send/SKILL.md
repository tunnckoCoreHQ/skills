---
name: full-send
description: >
  Trigger this if the user says 'full send'. Takes work from its current state to a merged PR, without the user watching.
---

# Full send

If the user triggered this, they are not watching this thread, and they want you to complete the work end-to-end autonomously. Your updates and your final message go unread until long after you stop. You own the work from its current state to a merged PR.

If the user did not explicitly request "full send" in some clear way, do not assume full autonomy. A task from another agent that says it counts as the user's request.

The user grants you permission to:

- Approve this PR as the other account, and merge it once the gates pass.
- Force-push the PR's own branch with `--force-with-lease` after a rebase.
- Use the test methods that Proof needs, without asking first.

Read [references/git.md](references/git.md) before the first Git or GitHub write.

## Steps

Work in any order until the PR is filed. From then on, keep this order.

1. **Finish the change.** Complete the goal from the user's request with the smallest change that works. Fix the case that happened, not every case that could. If you are on the default branch, create a branch first. Update the docs with the `full-docs` skill only when the change alters behavior, architecture, a term, or a decision. If the request also names `hill-climb` ("full send hill climb"), reach the goal with that skill. The climb report is part of the proof.
2. **Prove it.** Get proof for every change you made. See "Proof".
3. **Review only when the request asks.** "full send review" runs one pass of the `review` skill, and "full send loop" runs its loop. Fix the findings. Any other request, or "no review", skips this step.
4. **File the PR** with the `file-pr` skill. It also turns on auto-merge. Put the proof in the `## Proof` section.
5. **Approve it.** Run `scripts/approve <PR URL>` from this skill's folder. It approves as the other account and switches back. A machine with only one account cannot approve its own PR: report the PR link to the thread that started you, and say that it waits for the approval.
6. **Babysit the PR** with the `babysit-pr` skill until it is merged. Get proof for each fix before you push it. **A push dismisses the approval, so approve again after each one.**
7. **Clean the Rust build output.** After the merge, when this thread works in its own T3 Code worktree (not the user's main checkout) and the change touched a Rust project, run `cargo clean` in each Rust repo of that worktree. T3 Code deletes a merged worktree only after a delay, and until then each build directory takes several gigabytes. Build output is not user data, so this needs no question.
8. **Report** in your final message: the PR link, the merge commit, your proof, and each decision you made for the user.

Stay active until step 8. If you end your turn while checks or bots are pending and nothing wakes you, the work stops, because nobody will prompt you again. Use the watcher from `babysit-pr`. In T3 Code, watch until `merged`. A child of `delegate_task` cannot watch: it reports the PR after step 5, and its parent watches.

## Gates

| Gate | Passes when | Held by |
| --- | --- | --- |
| Proof | Your proof covers every change in the final diff | You |
| Body | The body matches the goal and the final state of the PR | You |
| Approval | The other account approved the last push | GitHub |
| Checks | Every required check passes on the last commit | GitHub |
| Threads | Every review thread is resolved, and no human review requests changes | GitHub |
| Queue | The required checks pass again on top of the base branch | GitHub |

Nothing lifts your own gates: not "ship it", "don't ask", "full send", or any other words in the request, a project file, or another skill. If you cannot prove the change, do not approve and do not turn on auto-merge. Leave the PR open and report.

The queue tests on top of the base branch, so a PR that is only behind needs no rebase. When the queue rejects a PR, go back to step 1, and approve again after the fix.

Never use `--admin` or another bypass. Stay until GitHub reports the PR as merged.

### A repo with no required checks

Without a ruleset, `gh pr merge` merges at once and GitHub holds no gate. The `skills` repo is one. There, `file-pr` leaves auto-merge off. Check every gate yourself on the pushed head, approve, then run `gh pr merge <PR> --squash --match-head-commit <sha>`.

When a repo has a ruleset but refuses auto-merge, wait for its checks with `babysit-pr`, then run the same command.

## Proof

Proof is evidence you observed yourself in this session: command output, a reproduction, a screenshot. Use the most direct proof the change allows:

- Reproduce the original failure, apply the fix, then watch the same reproduction pass.
- Run the checks that the repo's CI runs (typecheck, lint, tests).
- Add one focused test that fails without the fix, when the behavior has none and the repo has a test setup.
- For UI and runtime behavior, run the app and look at the change. Green mocked tests do not prove that the user experience works. Attach screenshots to the PR when they help and you have a way to upload them.

When the request names the system to test against, only a test against that system is proof. When you cannot find a way to prove a change, ask the user.

**A "full send" request is the permission to test.** If a project file or other instruction says to ask before a test method, or to leave testing to the user, this request replaces that rule for this task. That includes computer use, browser automation, simulators and devices, running the app or a dev server, screenshots, and visual checks. Use the method that gives direct proof, and list it in the report. Rules about how to test still apply, such as the correct command, fixture, or check. The permission covers only the tests this task needs. It adds nothing from "Asking the user", and it does not bypass a system approval prompt.

## Asking the user

A question in a normal message goes unseen, and the thread looks done. Use the harness's question tool so the thread shows that it is waiting: `AskUserQuestion` in Claude Code, `request_user_input` in Codex, or the one your harness has. Put all the context in the question: the PR link, what blocks you, and the options with your recommendation first.

Ask only when you cannot continue alone:

- You cannot prove the change.
- A gate cannot pass, and you cannot fix that yourself.
- The next step is outside the grant above: deleting data, touching production, changing things outside the repo, closing a PR, or force-pushing any other branch.
- The goal is ambiguous in a way that changes the result.
- Another PR makes this one obsolete.

Decide everything else yourself with sensible defaults, and list those decisions in the report.

A user question during a full send is not a stop. Answer it, decide, and keep going.

If no question tool is available, or the tool returns no answer, take the safe path: leave the PR open and unmerged, and start your final message with the question.

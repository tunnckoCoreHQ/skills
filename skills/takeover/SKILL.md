---
name: takeover
description: >
  Trigger this if the user says "takeover" or "take over" with a PR or issue.
---

# Takeover

Own a PR or an issue from its current state to a merged PR, or held with "full stop".

## Read the request

**Target:** a PR or issue number, or its link. A bare #203 can be either, so ask GitHub which one it is.

**Mode:** "full stop" runs the `full-stop` skill. Anything else runs the `full-send` skill. The takeover request is the permission for that skill.

**Review:** the words "review" and "loop" mean the same as in `full-send`. Without one of them, no review runs.

## Steps

1. **Read the target in full:** the body, every comment, and linked issues and PRs. For a PR, also read its diff, reviews, and CI state. Take the goal from all of these, not from the title.
2. **Get the branch.**
   - **Issue:** branch from the fresh default branch. In T3 Code the thread usually already has its own worktree and branch, so use that one. The PR body closes the issue (`Closes #203`). In T3 Code, link the issue with `link_issue`.
   - **PR:** check out its branch with `gh pr checkout`. Keep the author's commits. Rebase on the base branch if it is behind. If you cannot push to its branch, stop and ask the user. If the PR author is not tunnckoCore or olstenlarck, add a `Co-authored-by` trailer for them to your commits.
3. **Run the mode skill** on this branch. For a PR, the work is what the PR and its open review threads still ask for. Update the existing PR instead of filing a new one.
4. **Stop** only at the mode skill's end state, with every required check green on the final head.

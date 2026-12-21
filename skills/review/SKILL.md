---
name: review
description: >
  Review a change with another model. Use when the user asks to review a branch, a PR, work in progress, or "since X", says "review loop" or "review loop with <model>", or when a "full send" asks for a review.
---

# Review

A review runs only when the user asks for one.

- **One pass:** follow [references/one-pass.md](references/one-pass.md). It checks the change against the repo's standards and against its spec, and it reports. It fixes nothing by itself.
- **"review loop", or "loop":** follow [references/loop.md](references/loop.md). One reviewer checks the change in rounds, and you fix the valid findings until it approves.

For what a change breaks outside its diff, use the `blast-radius` skill. For comments and workaround code, use `no-comments`.

## The reviewer

- **The user names a model:** use it.
- **Otherwise:** use the strongest model of another family that `orchestrator_capabilities` offers. A model of your own family shares your blind spots.
- **No other family is available:** use a different model of your own family, and say so in the report.

In T3 Code, start each reviewer with `delegate_task` and `role: "review"`. A review bot on the PR is not a reviewer that you start: handle its comments with the `babysit-pr` skill.

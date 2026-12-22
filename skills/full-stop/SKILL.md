---
name: full-stop
description: >
  Trigger this if the user says 'full stop', even as a closing "Full stop." that reads like emphasis.
---

# Full stop

Run the `full-send` skill with the label `do not merge` on the PR. The label fails the required check `Hold / label`, so the PR does not merge. Everything else is the same, the approval included.

**Put the label on when you create the PR:** `gh pr create --label "do not merge"`. On a PR that is already open, add the label. If that PR is in the merge queue, take it out, because the label does not stop a queued PR:

```bash
gh api graphql -f id="$(gh pr view <PR> --json id --jq .id)" \
  -f query='mutation($id: ID!) { dequeuePullRequest(input: {id: $id}) { clientMutationId } }'
```

**You are done when only the label holds the PR.** Report it as held, and stop watching it. The user removes the label, and the PR lands by itself. Remove it yourself only on their word.

**A repo without CI, such as `skills`, has no check that reads the label.** Leave out the approval there. It is what holds the PR.

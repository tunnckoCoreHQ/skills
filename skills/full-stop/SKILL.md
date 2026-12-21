---
name: full-stop
description: >
  Trigger this if the user says 'full stop', even as a closing "Full stop." that reads like emphasis.
---

# Full stop

Run the `full-send` skill, and hold the PR with the label `do not merge`. An explicit "full stop" gives every permission of `full-send` except the merge.

1. **Check that the label can block.** The repo must require the check `Hold / label`:

   ```bash
   gh api repos/<owner>/<repo>/rules/branches/<base> \
     --jq '[.[] | select(.type == "required_status_checks").parameters.required_status_checks[].context] | index("Hold / label") != null'
   ```

   On `false`, the label holds nothing. Leave auto-merge off, turn it off if it is on, never run `gh pr merge`, and go to step 3.
2. **Label the PR before auto-merge is on.** Create it with `gh pr create --label "do not merge"`. For a PR that is already open, add the label, and take the PR out of the merge queue if it is in one: the label does not stop a queued PR. Turn on auto-merge only when the PR shows the label.

   ```bash
   gh api graphql -f id="$(gh pr view <PR> --json id --jq .id)" \
     -f query='mutation($id: ID!) { dequeuePullRequest(input: {id: $id}) { clientMutationId } }'
   ```
3. **Stop before the merge.** Every other gate has passed, and only the hold is left. Report the PR as held, and stop watching it.

The user lands the PR by removing the label, or by saying so where there is no label. Remove it yourself only on their word. Then finish `full-send` from its babysit step.

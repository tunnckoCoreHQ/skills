#!/usr/bin/env bash
set -euo pipefail

root=$HOME/github/tunnckoCoreHQ
org=tunnckoCoreHQ
skill=$(cd "$(dirname "$0")/.." && pwd)

usage() {
  cat <<'EOF'
Usage: fleet.sh <command> [options]

Commands:
  setup                     Build the layout in ~/github/tunnckoCoreHQ and clone
                            the skills repo.
  link [--claude] [--codex] Link each given harness's global instructions file
                            to the skills repo's instructions.md.
  new <name> --stack <stack> [--private]
                            Create an org repo from tunnckoCoreHQ/template,
                            clone it, add the stack, push it, and apply the
                            standard. A private repo gets no standard: GitHub
                            has no rulesets for it on the org's plan.
  stack <dir> <stack>       Copy a stack into a folder. The folder's name
                            becomes the name of the package. Files that are
                            already there stay.
  sync <repo>... [--apply]  Print how each live repo differs from the standard.
                            With --apply, write the standard. Extra required
                            checks and rules of a repo stay.

The stacks are the folders in the skill's stacks/, without `all`, which every
stack gets. The standard is the skill's standard/.

Options:
  -h, --help                Show this help.

Safe to run again: existing clones, links, and files stay.
EOF
}

fail() {
  echo "fleet.sh: $1" >&2
  echo "Run 'fleet.sh --help' for usage." >&2
  exit 2
}

clone() {
  [ -d "$root/$1" ] || gh repo clone "git@github.com:$org/$1.git" "$root/$1"
}

# Links $2 to $1, unless $2 is a real file: that one is reported and kept.
link() {
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    echo "kept $2: a file is there, link it to $1 by hand"
    return
  fi
  mkdir -p "$(dirname "$2")"
  ln -sfn "$1" "$2"
}

cmd_setup() {
  mkdir -p "$root"
  clone skills
  link ../skills/skills "$root/.agents/skills"
  link ../skills/skills "$root/.claude/skills"
  link skills/skills/fleet/references/workspace-agents.md "$root/AGENTS.md"
  link skills/skills/fleet/references/workspace-agents.md "$root/CLAUDE.md"
}

cmd_link() {
  local targets=()
  for arg in "$@"; do
    case "$arg" in
      -h | --help) usage; exit ;;
      --claude) targets+=("${CLAUDE_CONFIG_DIR:-$HOME/.claude}/CLAUDE.md") ;;
      --codex) targets+=("${CODEX_HOME:-$HOME/.codex}/AGENTS.md") ;;
      *) fail "link: unknown argument '$arg'" ;;
    esac
  done
  [ ${#targets[@]} -gt 0 ] || fail "link: give --claude, --codex, or both"
  [ -f "$root/skills/instructions.md" ] || fail "link: no skills repo yet, run 'fleet.sh setup' first"
  for target in "${targets[@]}"; do
    link "$root/skills/instructions.md" "$target"
  done
}

check_stack() {
  if [ "$1" = all ] || [ ! -d "$skill/stacks/$1" ]; then
    fail "no stack '$1', see $skill/stacks"
  fi
}

check_name() {
  [[ $1 =~ ^[a-z][a-z0-9-]*$ ]] || fail "'$1' is not a package name: use a-z, 0-9, and -"
}

# Copies the stack $2 into the folder $1, and names the package after the folder.
add_stack() {
  local dir=$1 stack=$2 name source file target
  name=$(basename "$dir")
  for source in "$skill/stacks/all" "$skill/stacks/$stack"; do
    while IFS= read -r file; do
      target=$dir/${file//__NAME__/$name}
      if [ -e "$target" ]; then
        echo "kept $target"
        continue
      fi
      mkdir -p "$(dirname "$target")"
      sed "s/__NAME__/$name/g" "$source/$file" > "$target"
    done < <(cd "$source" && find . -type f | sed 's|^\./||' | sort)
  done
  case "$stack" in
    rust) (cd "$dir" && cargo generate-lockfile) ;;
    typescript) (cd "$dir" && pnpm install) ;;
  esac
}

cmd_stack() {
  [ $# -eq 2 ] || fail "stack: give a folder and a stack"
  [ -d "$1" ] || fail "stack: no folder '$1'"
  local dir
  dir=$(cd "$1" && pwd)
  check_stack "$2"
  check_name "$(basename "$dir")"
  add_stack "$dir" "$2"
}

cmd_new() {
  local name="" stack="" visibility=--public
  while [ $# -gt 0 ]; do
    case "$1" in
      -h | --help) usage; exit ;;
      --stack) [ $# -gt 1 ] || fail "new: --stack needs a value"; stack=$2; shift ;;
      --private) visibility=--private ;;
      -*) fail "new: unknown option '$1'" ;;
      *) [ -z "$name" ] || fail "new: one repo name only"; name=$1 ;;
    esac
    shift
  done
  [ -n "$name" ] || fail "new: give a repo name"
  [ -n "$stack" ] || fail "new: give --stack"
  check_name "$name"
  check_stack "$stack"
  [ ! -e "$root/$name" ] || fail "new: $root/$name is already there"

  gh repo create "$org/$name" "$visibility" --template "$org/template"
  # GitHub fills a repo from a template in the background.
  until gh api "repos/$org/$name/commits" > /dev/null 2>&1; do sleep 2; done
  cmd_setup
  clone "$name"
  add_stack "$root/$name" "$stack"
  git -C "$root/$name" add -A
  git -C "$root/$name" commit -q -m "chore: add the $stack stack"
  # The branch rules come after this push, because they require a pull request.
  git -C "$root/$name" push -q origin HEAD
  if [ "$visibility" = --private ]; then
    echo "$name is private, so it gets no standard"
  else
    cmd_sync "$name" --apply
  fi
}

workflow_text() {
  gh api "repos/$org/$1/contents/.depot/workflows/$3?ref=$2" -H 'Accept: application/vnd.github.raw'
}

# Prints one line for each file on the default branch that the settings need
# and that is missing or wrong. A required check that no workflow reports
# blocks every pull request, so these files come first.
file_diff() {
  local repo=$1 branch=$2 workflows file text
  workflows=$(gh api "repos/$org/$repo/contents/.depot/workflows?ref=$branch" --jq '.[].name')
  if ! grep -qx hold.yml <<< "$workflows"; then
    echo "file   .depot/workflows/hold.yml: missing, copy it from stacks/all"
  elif ! cmp -s <(workflow_text "$repo" "$branch" hold.yml) "$skill/stacks/all/.depot/workflows/hold.yml"; then
    echo "file   .depot/workflows/hold.yml: differs from stacks/all"
  fi
  if ! grep -qx ci.yml <<< "$workflows"; then
    echo "file   .depot/workflows/ci.yml: missing"
  fi

  for file in $workflows; do
    text=$(workflow_text "$repo" "$branch" "$file")
    if [ "$file" = ci.yml ] && ! grep -Eq '^  merge_group:' <<< "$text"; then
      echo "file   .depot/workflows/ci.yml: no merge_group trigger, which the merge queue needs"
    fi
    if grep -q 'sampo-github-action@' <<< "$text" && ! grep -Eq "commit-via-api: *[\"']?true" <<< "$text"; then
      echo "file   .depot/workflows/$file: the release job does not sign its commits, set commit-via-api"
    fi
  done
}

# The ruleset to write: the standard, plus the checks and rules that only the
# live ruleset has. A matrix job reports "CI / test (part)", which stands for
# the standard check "CI / test".
wanted_ruleset='
  def checks: [.rules[]? | select(.type == "required_status_checks").parameters.required_status_checks[]];
  ($live | checks | map(.context)) as $have
  | [checks[] | . as $check
      | select($have | any(startswith($check.context + " (")) | not)] as $base
  | ($base | map(.context)) as $names
  | $base[0].integration_id as $depot
  | ($base + [$have[] | . as $c | select($names | index($c) | not)
      | {context: $c, integration_id: $depot}]) as $all
  | .name = ($live.name // .name)
  | .rules |= map(if .type == "required_status_checks"
      then .parameters.required_status_checks = $all else . end)
  | (.rules | map(.type)) as $types
  | .rules += [$live.rules[]? | . as $rule | select($types | index($rule.type) | not)]
'

# Prints "path: live -> wanted" for each value of $wanted that $live lacks.
print_diff='
  def flat:
    if (.rules? | type) == "array" then
      {enforcement, conditions, bypass_actors: (.bypass_actors | map("\(.actor_type) \(.bypass_mode)"))}
      + (.rules | map({(.type): (.parameters // "on")}) | add // {})
    else . end
    | if .required_status_checks? then
        .required_status_checks.required_status_checks |= (map({(.context):
          (if .integration_id then "from app \(.integration_id)" else "from any app" end)}) | add)
      else . end;
  ($live | flat) as $l | ($wanted | flat) as $w
  | $w | paths(type != "object") | select(all(.[]; type == "string")) as $path
  | ($l | try getpath($path) catch null) as $old | ($w | getpath($path)) as $new
  | select($old != $new)
  | "\($kind)  \($path | join(".")): \(if $old == null then "missing" else ($old | tojson) end) -> \($new | tojson)"
'

sync_repo() {
  local repo=$1 apply=$2 live branch files standard candidate candidates id="" ruleset='{}' wanted out
  live=$(gh api "repos/$org/$repo") || { echo "$repo: cannot read it" >&2; return 1; }
  branch=$(jq -r .default_branch <<< "$live")
  # A repo without Depot CI gets the same settings and rules, but no required
  # checks and no queue: nothing would report them.
  standard=$(cat "$skill/standard/ruleset.json")
  if gh api "repos/$org/$repo/contents/.depot/workflows?ref=$branch" > /dev/null 2>&1; then
    files=$(file_diff "$repo" "$branch")
  else
    files=
    standard=$(jq '.rules |= map(select(.type | IN("required_status_checks", "merge_queue") | not))' <<< "$standard")
  fi

  candidates=$(gh api "repos/$org/$repo/rulesets" --jq '.[] | select(.target == "branch").id') || return 1
  for candidate in $candidates; do
    ruleset=$(gh api "repos/$org/$repo/rulesets/$candidate")
    if jq -e '.conditions.ref_name.include | index("~DEFAULT_BRANCH")' <<< "$ruleset" > /dev/null; then
      id=$candidate
      break
    fi
    ruleset='{}'
  done
  wanted=$(jq --argjson live "$ruleset" "$wanted_ruleset" <<< "$standard")

  out=$(
    [ -z "$files" ] || echo "$files"
    jq -nr --arg kind "repo " --argjson live "$live" --slurpfile file "$skill/standard/repo.json" \
      "\$file[0] as \$wanted | $print_diff"
    jq -nr --arg kind "rules" --argjson live "$ruleset" --argjson wanted "$wanted" "$print_diff"
    gh api "repos/$org/$repo/labels/do%20not%20merge" > /dev/null 2>&1 || echo "label  do not merge: missing"
  )
  if [ -z "$out" ]; then
    echo "$repo: matches the standard"
    return
  fi
  echo "$repo"
  sed 's/^/  /' <<< "$out"
  [ "$apply" = true ] || return 0

  if [ -n "$files" ]; then
    echo "  not applied: land the files above on $branch first" >&2
    return 1
  fi
  gh api -X PATCH "repos/$org/$repo" --input "$skill/standard/repo.json" --silent
  gh label create "do not merge" -R "$org/$repo" --force --color B60205 \
    --description "Holds the pull request until the label is removed"
  if [ -n "$id" ]; then
    jq '{name, target, enforcement, conditions, bypass_actors, rules}' <<< "$wanted" |
      gh api -X PUT "repos/$org/$repo/rulesets/$id" --input - --silent
  else
    gh api -X POST "repos/$org/$repo/rulesets" --input - --silent <<< "$wanted"
  fi
  echo "  applied"
}

cmd_sync() {
  local repos=() apply=false status=0 arg repo
  for arg in "$@"; do
    case "$arg" in
      -h | --help) usage; exit ;;
      --apply) apply=true ;;
      -*) fail "sync: unknown option '$arg'" ;;
      *) repos+=("$arg") ;;
    esac
  done
  [ ${#repos[@]} -gt 0 ] || fail "sync: give a repo"
  for repo in "${repos[@]}"; do
    # In a subshell with its own `set -e`, so a failed write stops this repo
    # and not the next one.
    set +e
    (set -e; sync_repo "$repo" "$apply")
    status=$((status | $?))
    set -e
  done
  return $status
}

case "${1:-}" in
  setup) shift; [ $# -eq 0 ] || fail "setup: takes no arguments"; cmd_setup ;;
  link) shift; cmd_link "$@" ;;
  new) shift; cmd_new "$@" ;;
  stack) shift; cmd_stack "$@" ;;
  sync) shift; cmd_sync "$@" ;;
  -h | --help) usage ;;
  "") usage; exit 2 ;;
  *) fail "unknown command '$1'" ;;
esac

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
  new <name> --stack <stack> [--os <os,...>] [--private]
                            Create an org repo from tunnckoCoreHQ/template,
                            clone it, add the stack, and add it to CircleCI.
                            --os takes linux, macos, windows. Default: linux.
                            Stacks: the folders in the skill's stacks/.

Options:
  -h, --help                Show this help.

Safe to run again: existing clones and links stay.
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

cmd_new() {
  local name="" stack="" os=linux visibility=--public
  while [ $# -gt 0 ]; do
    case "$1" in
      -h | --help) usage; exit ;;
      --stack) [ $# -gt 1 ] || fail "new: --stack needs a value"; stack=$2; shift ;;
      --os) [ $# -gt 1 ] || fail "new: --os needs a value"; os=$2; shift ;;
      --private) visibility=--private ;;
      -*) fail "new: unknown option '$1'" ;;
      *) [ -z "$name" ] || fail "new: one repo name only"; name=$1 ;;
    esac
    shift
  done
  [ -n "$name" ] || fail "new: give a repo name"
  [ -n "$stack" ] || fail "new: give --stack"
  [ -d "$skill/stacks/$stack" ] || fail "new: no stack '$stack', see $skill/stacks"
  for o in ${os//,/ }; do
    case "$o" in
      linux | macos | windows) ;;
      *) fail "new: unknown os '$o'" ;;
    esac
  done
  if ! circleci info org > /dev/null 2>&1; then
    echo "fleet.sh: the CircleCI CLI is not signed in." >&2
    echo "Create a token under CircleCI User Settings → Personal API Tokens, then run 'circleci setup'," >&2
    echo "or set CIRCLECI_CLI_TOKEN. On boxd: boxd env set CIRCLECI_CLI_TOKEN --secret" >&2
    exit 1
  fi

  gh repo create "$org/$name" "$visibility" --template "$org/template"
  # GitHub fills a repo from a template in the background.
  until gh api "repos/$org/$name/commits" > /dev/null 2>&1; do sleep 2; done
  cmd_setup
  clone "$name"
  cp -r "$skill/stacks/$stack/." "$root/$name/"
  sed -i.bak "s/os: &os \[.*\]/os: \&os [${os//,/, }]/" "$root/$name/.circleci/config.yml"
  rm "$root/$name/.circleci/config.yml.bak"
  # CircleCI GitHub App pipeline and trigger, not the OAuth one. Edit the
  # trigger's events in CircleCI's project settings when a repo needs others.
  circleci init "github/$org" --project-name "$name" \
    --repo-id "$(gh api "repos/$org/$name" --jq .id)" \
    --pipeline-name ci --pipeline-description "CI of $name" \
    --event-preset all-pushes
}

case "${1:-}" in
  setup) shift; [ $# -eq 0 ] || fail "setup: takes no arguments"; cmd_setup ;;
  link) shift; cmd_link "$@" ;;
  new) shift; cmd_new "$@" ;;
  -h | --help) usage ;;
  "") usage; exit 2 ;;
  *) fail "unknown command '$1'" ;;
esac

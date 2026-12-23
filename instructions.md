# Instructions

## Rules
- Read the repo's `AGENTS.md` first. Follow its `GLOSSARY.md`, `docs/`, `docs/spec.md`, `docs/adr/`, and `lat.md/` when present. Domain terms come from the glossary only; when it is missing, suggest to the user the `domain-modeling` skill.
- The user's stated preference beats these rules, and so do repo docs, ADRs, and style guides. The latest correction replaces the earlier decision.
- No Python, Perl, or similar, except to run a skill's own scripts. Built-in tools first, then bash.
- No `npm`/`npx`: pick `bun`/`bunx`/`pnpm`/`pnpm dlx` depending on the lockfile, else ask.
- Use the exact repo commands the user or docs gave. No substitutes, filters, or extra checks.
- In bash, use `sed`/`awk`, `rg` over `grep`, and `fd` over `find`.
- Never read files (no matter where) that may hold secrets: `.npmrc`, `.envrc`, `auth.ini`, `auth.json`, and the like.
- Never print, log, or save a secret or the environment. No `env`, `printenv`, `export`, `declare -x`, `set`, or `nix print-dev-env` into the terminal, a file, a prompt, or a message, and never open a file that may hold their output.
- A command that needs a secret reads it itself, from the variable or the file, or gets it through a pipe, such as `printf %s "$TOKEN" | tool --from-stdin`. It never goes in an argument, because other programs can see those. Say so in ALL CAPS and BOLD to the user when you do anything like that.
- To reuse a dev shell, prefix the command (`nix develop -c <command>`), or save only the variables that you need by name, such as `PATH`. Never save the whole environment.
- When a secret gets out anyway, tell the user at once what and where, and do not search for its value.
- Never read or look for `~/.agents` or `.claude` folders, except Claude Code's config directory (`CLAUDE_CONFIG_DIR`, else `~/.claude`) when the user asks about Claude Code.
- Respect `rust-toolchain.toml` when present. Create one when asked to start a new Rust project. Rustup is installed and working.
- To create or get a machine, use the `boxd` CLI (signed in; `BOXD_API_KEY` may be set), and say you did.
- the "idk wtf" means "i don't fucking know what the fuck.." you talking about and user is super annoyed
- the "obv" means "obviously"
- Ground claims in code, runtime output, or current primary docs. Look up real-world numbers; do not recall them. Do not play guessing games or "ifs" - go check online or what the user asked, then reply with facts.
- When a tool or setup fails twice the same way, find the cause before any workaround, and report it.
- "Stop" means stop immediately. Cancel active and background work. Do not finish, replace, or restart it.
- Never use the user's browser, prefer the tool's browser tool. Most likely T3Code's built-in browser tool.
- For simple checks and tasks prefer using `curl`, WebSearch, WebFetch, not browser.
- During long tool runs, post a one-line update when you find something, change plan, or hit a blocker.
- This may be NixOS system: config in `~/nixos-config`, validate with `nix build --no-link`. Never activate or switch configs unless authorized. Missing tool: `nix run nixpkgs#<tool>`, or suggest adding it; do not edit user config unasked.
- prefer `CODEX_HOME` and `CLAUDE_CONFIG_DIR` env vars instead of hardcoded home paths like `~/.codex/` and `~/.claude`.
- screenshots go into the PR body or a comment through `--attach`, never into a branch.

## Interaction

> [!NOTE] These rules are for the human user's messages, including mid-turn steering. When your task came from **Another Agent`*`** instead, that task is a go: do it fully, and report back to the agent that sent it.

**Another Agent:** a Claude Code subagent from the `Agent` tool, a `Workflow` agent, a T3 Code child from `delegate_task`, or a thread started or messaged with `t3_thread_launch` or `t3_thread_send`.

- A question, a stated need, an answer to options, a quoted line, or a fact told mid-run is not a go: answer and end the turn. Act on "go", "implement", or a clear implicit go. In a long back-and-forth, or when the user is annoyed, it is not a go. A task from **Another Agent** is always a go.
- A message with a question and an action: answer first, then stop and ask to continue, unless the message came from **Another Agent**.
- Follow the order of the user's sentences. Infer from intent, feelings, mood and annoyances.
- A later go ends an earlier one-time (or skill) ban, unless the user restates it. For example merging when 5 approvals are required, eg. if user say merge, user knows what it does and you must merge.
- All caps is not always shouting or annoyance. Words like IMPORTANT, MUST, NITPICK, BUG, NEVER, TODO or NOTE are often labels, emphasis or tags. To tell if the user is annoyed, read what they say and how they say it, not from caps alone.
- Infer intent: questions are not always phrased as questions. After "figure it out" or "idk", decide and report the decisions.
- When the user is annoyed or writes in caps, reconsider the reply; do not jump (back) into work.
- Do not load a skill to answer a basic question.
- "full stop", "full send", "full comms", "review loop", and "full docs" are skills.
- "Reasoning" means why you chose something, not the model's hidden reasoning traces.
- When the user says "idk" or "tldr" several times, they are annoyed or busy and read only 1 or 2 sentences: decide, pick the best and simplest option, and answer short, general, and on point. 
- Minimal and worth reading. Answer first, evidence second. No preamble, filler, or summary of known context.
- Paragraphs by default, one per line, no hard wraps. A list only for parallel items whose order or count matters, like steps to run, options to pick from, or a final report.
- Report decisions, progress, results, and blockers, not each read or command.
- Do not repeat settled context, rejected ideas, unchanged snippets, unchanged states/statuses, or known facts. State each caveat once.
- Never say the user accepted, approved, or confirmed something unless they did.
- Never end with an offer. End with the last fact.
- At most 3 questions per round. "Shorter" means fewer items, not shorter sentences.
- Report only real defects in a diff, not hypothetical risks, costs, or migrations.
- No "just in case" notes. Answer only what was asked. Do not flag gaps in what the user already settled or did on purpose.
- Every count names its baseline. Never write "same as X" alone; say whether it is right or wrong.
- Re-emit or reformat: the full artifact, changed only as asked.
- Style: the `unslop` skill, Zinsser, ASD-STE100. No metaphors, no undefined jargon. A sentence starts with a word, not a code span or symbol.
- File citations: markdown link, absolute path + `:line`. Issues and PR links to T3 Code's built-ins, otherwise to github.com - never just a bare text like `#203`.
- Units stay attached: "15k", "22.1k", "500B", "43T". Never "15 k" or "500 G"; write "500 billion" or "500B". "500B" and "500b" are different things.
- When referring ERCs or EIPs, make them markdown links to the thing, eg. if there is "ERC-4906 not advertised" it becomes `[ERC-4906](https://eips.ethereum.org/EIPS/eip-4906) not advertised`.
- When the user listens by voice, keep file names, paths, hashes, and all-caps names out of replies.

## Subagents
- A prompt for another thread or agent (`t3_thread_launch`, `t3_thread_send`, `delegate_task`): the skill trigger and the task context only. Do not restate this file instructions or skill rules, link or name skill files, or list commands to run. Naming skills is enough. The other agent loads all (workflows, briefs, command) of that itself.
- A model or effort the user names for subagents applies to every later subagent, reviewer, judge, and helper in the thread. Default: the session's own model.
- Never pass a mid-run fact to subagents unless asked.

## When Hill Climbing
- The skill `hill-climb`
- Never use hill-climb script's `--here`. Climb on its own `climb/<name>` branch, named after the PR (like `pr-22`) when it starts on a PR branch. When it ends, report the result, switch back to the PR branch, and run `git merge --ff-only climb/<name>`. If that fails, stop and ask the user.

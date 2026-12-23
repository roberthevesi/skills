#!/bin/sh
# wright safety hook (Claude Code, PreToolUse on Bash).
#
# Turns two of wright's safety defaults into checks:
#   - refuse any push to the default branch, including force-pushes, --all and --mirror;
#   - ask for approval before a production deploy: publishing a GitHub release, a --prod
#     or --production deploy, a production workflow run, a production Wrangler deploy,
#     or any command containing text listed under "Production deploy commands:" in the
#     project's .agents/wright.md.
#
# It reads the tool call from standard input, prints a decision as JSON, and never
# changes anything. Commands it doesn't recognise pass through untouched.

input=$(cat)

# The command and working directory from the tool call (JSON strings, escapes kept).
command=$(printf '%s' "$input" | sed -nE 's/.*"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | head -n 1)
cwd=$(printf '%s' "$input" | sed -nE 's/.*"cwd"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | head -n 1)
[ -n "$command" ] || exit 0
[ -d "$cwd" ] || cwd=$(pwd)

decide() { # decision, reason
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"%s","permissionDecisionReason":"%s"}}\n' "$1" "$2"
  exit 0
}

# Split chained commands so each part is checked on its own.
parts=$(printf '%s\n' "$command" | sed -E 's/\\n/\n/g; s/(&&|\|\||;|\|)/\n/g')

# 1. Pushes to the default branch.
if printf '%s\n' "$parts" | grep -Eq '(^|[[:space:]])git([[:space:]]+-C[[:space:]]+[^[:space:]]+)?[[:space:]]+push([[:space:]]|$)'; then
  default=$(git -C "$cwd" symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null | sed 's|^origin/||')
  [ -n "$default" ] || default=main
  current=$(git -C "$cwd" branch --show-current 2>/dev/null)
  printf '%s\n' "$parts" | grep -E '(^|[[:space:]])git([[:space:]]+-C[[:space:]]+[^[:space:]]+)?[[:space:]]+push([[:space:]]|$)' |
  while IFS= read -r push; do
    args=$(printf '%s' "$push" | sed -E 's/.*[[:space:]]push//')
    # Explicit refspecs naming the default branch: main, +main, HEAD:main, refs/heads/main.
    if printf '%s\n' "$args" | grep -Eq "(^|[[:space:]:+/])$default([[:space:]]|\$)"; then echo deny; break; fi
    if printf '%s\n' "$args" | grep -Eq '(^|[[:space:]])--(all|mirror)([[:space:]]|$)'; then echo deny; break; fi
    # No refspec at all (only options and maybe a remote) while on the default branch.
    refs=$(printf '%s\n' "$args" | tr ' ' '\n' | grep -Ev '^(-.*)?$' | sed -n '2,$p' | grep -Ev '^(HEAD|@)$')
    if [ -z "$refs" ] && [ "$current" = "$default" ]; then echo deny; break; fi
  done | grep -q deny &&
    decide deny "wright safety default: never push to the default branch ($default). Push a topic branch and open a pull request instead."
fi

# 2. Production deploys.
reason="wright safety default: this looks like a production deploy, which needs the user's explicit yes."
printf '%s\n' "$parts" | grep -Eq 'gh[[:space:]]+release[[:space:]]+create' &&
  ! printf '%s\n' "$parts" | grep -Eq 'gh[[:space:]]+release[[:space:]]+create.*--draft' && decide ask "$reason"
printf '%s\n' "$parts" | grep -Eq 'gh[[:space:]]+release[[:space:]]+edit.*--draft(=|[[:space:]]+)false' && decide ask "$reason"
printf '%s\n' "$parts" | grep -Ei '(vercel|netlify|deploy)' | grep -Eq '(^|[[:space:]])--prod(uction)?([[:space:]=]|$)' && decide ask "$reason"
printf '%s\n' "$parts" | grep -Eiq 'gh[[:space:]]+workflow[[:space:]]+run[[:space:]].*(prod|production|release)' && decide ask "$reason"
printf '%s\n' "$parts" | grep -Eiq 'wrangler[[:space:]].*deploy.*(--env[[:space:]=]+|-e[[:space:]]+)(prod|production)([[:space:]]|$)' && decide ask "$reason"

# 3. Production deploy commands named in the project profile.
root=$(git -C "$cwd" rev-parse --show-toplevel 2>/dev/null || printf '%s' "$cwd")
profile="$root/.agents/wright.md"
if [ -f "$profile" ]; then
  sed -n '/^- Production deploy commands:/,/^- [A-Z]/p' "$profile" | grep -o '`[^`]*`' | tr -d '`' |
  while IFS= read -r pattern; do
    [ -n "$pattern" ] && printf '%s\n' "$command" | grep -Fq -- "$pattern" && { echo ask; break; }
  done | grep -q ask && decide ask "$reason (listed under Production deploy commands in .agents/wright.md)"
fi

exit 0

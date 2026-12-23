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

# Undo JSON string escapes (\\ \" \/ \n \t), so the command reads as the shell sees it.
json_decode() {
  awk '{ gsub(/\\\\/, "\001"); gsub(/\\"/, "\""); gsub(/\\\//, "/"); gsub(/\\n/, "\n");
         gsub(/\\t/, "\t"); gsub(/\001/, "\\"); print }'
}

# The command and working directory from the tool call.
command=$(printf '%s' "$input" | sed -nE 's/.*"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | head -n 1 | json_decode)
cwd=$(printf '%s' "$input" | sed -nE 's/.*"cwd"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | head -n 1 | json_decode)
[ -n "$command" ] || exit 0
[ -d "$cwd" ] || cwd=$(pwd)

decide() { # decision, reason
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"%s","permissionDecisionReason":"%s"}}\n' "$1" "$2"
  exit 0
}

# Split chained commands so each part is checked on its own.
parts=$(printf '%s\n' "$command" | sed -E 's/(&&|\|\||;|\|)/\n/g')

# The branches a push from this directory must never reach. When origin/HEAD is unknown,
# protect both common defaults rather than guess one.
protected_branches() { # dir
  default=$(git -C "$1" symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null | sed 's|^origin/||')
  if [ -n "$default" ]; then printf '%s\n' "$default"; else printf 'main\nmaster\n'; fi
}

# Prints "deny <branch>" when one push command would update a protected branch.
check_push() { # dir, arguments after "push"
  dir=$1 args=$2
  current=$(git -C "$dir" branch --show-current 2>/dev/null)
  if printf '%s\n' "$args" | grep -Eq '(^|[[:space:]])--(all|mirror)([[:space:]]|$)'; then
    echo "deny every branch"; return
  fi
  # Positional words after the remote are refspecs; HEAD and @ mean the current branch.
  refs=$(printf '%s\n' "$args" | tr ' \t' '\n\n' | grep -Ev '^(-.*)?$' | sed -n '2,$p')
  for branch in $(protected_branches "$dir"); do
    for ref in $refs; do
      dest=${ref#+}; dest=${dest##*:}; dest=${dest#refs/heads/}
      [ "$dest" = "$branch" ] && { echo "deny $branch"; return; }
      case $dest in HEAD|@) [ "$current" = "$branch" ] && { echo "deny $branch"; return; } ;; esac
    done
    # No refspec pushes the current branch, unless only tags are pushed.
    if [ -z "$refs" ] && [ "$current" = "$branch" ] &&
      ! printf '%s\n' "$args" | grep -Eq '(^|[[:space:]])--tags([[:space:]]|$)'; then
      echo "deny $branch"; return
    fi
  done
}

# 1. Pushes to the default branch. Follow "cd <dir>" and "git -C <dir>" so each push is
#    checked against the repository it runs in.
verdict=$(printf '%s\n' "$parts" | {
  dir=$cwd
  while IFS= read -r part; do
    part=$(printf '%s' "$part" | sed -E 's/^[[:space:]]+//')
    # A failed cd leaves the shell where it was, so only follow one that can succeed.
    if printf '%s\n' "$part" | grep -Eq '^cd[[:space:]]+[^[:space:]]'; then
      target=$(printf '%s' "$part" | sed -E 's/^cd[[:space:]]+//; s/[[:space:]]+$//' | tr -d "\"'")
      if [ "$target" = "~" ]; then target=$HOME
      elif [ "${target#\~/}" != "$target" ]; then target=$HOME/${target#\~/}; fi
      if ! printf '%s' "$target" | grep -q '^/'; then target=$dir/$target; fi
      [ -d "$target" ] && dir=$target
    fi
    printf '%s\n' "$part" | grep -Eq '(^|[[:space:]])git([[:space:]]+-C[[:space:]]+[^[:space:]]+)?[[:space:]]+push([[:space:]]|$)' || continue
    here=$dir
    other=$(printf '%s' "$part" | sed -nE 's/.*git[[:space:]]+-C[[:space:]]+([^[:space:]]+)[[:space:]]+push.*/\1/p' | tr -d "\"'")
    if [ -n "$other" ]; then
      if [ "${other#\~/}" != "$other" ]; then other=$HOME/${other#\~/}; fi
      if printf '%s' "$other" | grep -q '^/'; then here=$other; else here=$dir/$other; fi
    fi
    result=$(check_push "$here" "$(printf '%s' "$part" | sed -E 's/.*[[:space:]]push//')")
    [ -n "$result" ] && { printf '%s\n' "$result"; break; }
  done
})
case $verdict in
  deny*) decide deny "wright safety default: never push to the default branch (${verdict#deny }). Push a topic branch and open a pull request instead." ;;
esac

# 2. Production deploys. Each part of a chained command is judged on its own.
reason="wright safety default: this looks like a production deploy, which needs the user's explicit yes."
printf '%s\n' "$parts" | grep -E 'gh[[:space:]]+release[[:space:]]+create' | grep -vq -- '--draft' && decide ask "$reason"
printf '%s\n' "$parts" | grep -Eq 'gh[[:space:]]+release[[:space:]]+edit.*--draft(=|[[:space:]]+)false' && decide ask "$reason"
printf '%s\n' "$parts" | grep -Ei '(vercel|netlify|deploy)' | grep -Eq '(^|[[:space:]])--prod(uction)?([[:space:]=]|$)' && decide ask "$reason"
printf '%s\n' "$parts" | grep -Eiq 'gh[[:space:]]+workflow[[:space:]]+run[[:space:]].*(prod|production|release)' && decide ask "$reason"
printf '%s\n' "$parts" | grep -Eiq 'wrangler[[:space:]].*deploy.*(--env[[:space:]=]+|-e[[:space:]]+)(prod|production)([[:space:]]|$)' && decide ask "$reason"

# 3. Production deploy commands named in the project profile: the backticked text in
#    that bullet and its indented continuation lines, and nowhere else.
root=$(git -C "$cwd" rev-parse --show-toplevel 2>/dev/null || printf '%s' "$cwd")
profile="$root/.agents/wright.md"
if [ -f "$profile" ]; then
  # As in Markdown, the bullet runs on through blank lines and lines indented to its
  # content (two or more spaces, or any tab in the indent, which reaches a tab stop), and
  # ends at anything less indented: another bullet, even one indented by a single space,
  # a heading or plain text.
  awk '/^- Production deploy commands:/ { on = 1; print; next }
       on && /^[[:space:]]*$/ { next }
       on && /^( *\t| {2,})/ { print; next }
       { on = 0 }' "$profile" |
    grep -o '`[^`]*`' | tr -d '`' |
    while IFS= read -r pattern; do
      [ -n "$pattern" ] && printf '%s\n' "$command" | grep -Fq -- "$pattern" && { echo ask; break; }
    done | grep -q ask && decide ask "$reason (listed under Production deploy commands in .agents/wright.md)"
fi

exit 0

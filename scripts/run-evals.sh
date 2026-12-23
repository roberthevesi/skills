#!/bin/sh
# Runs the eval cases in evals/ against the plugin in plugins/wright.
#
# `claude plugin eval` only reads cases from inside the plugin folder, and anything in
# that folder ships to the Claude directory. So the cases live at the repository root,
# and this script runs them on a temporary copy of the plugin.
#
# Usage: scripts/run-evals.sh [extra claude plugin eval options]
# Example: scripts/run-evals.sh --case 'sweep-*' --runs 1
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -R "$root/plugins/wright" "$work/wright"
cp -R "$root/evals" "$work/wright/evals"
rm -rf "$work/wright/evals/results"
stamp=$(date +%Y%m%d-%H%M%S)
mkdir -p "$root/evals/results"
# Trigger tests only check which skill starts, so a run without the plugin adds nothing.
claude plugin eval "$work/wright" --trust-plugin --no-publish --ablation none \
  --output-dir "$root/evals/results/$stamp" --report "$root/evals/results/$stamp/report.html" "$@"

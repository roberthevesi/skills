---
name: verify
description: "Prove a change works. Run the project's checks cheapest first, then check the change in the running app, then review the diff, sweep for siblings and capture screenshots of anything visible. Use after building, before every merge, and when the user asks \"does it work?\", \"is it ready?\" or \"run the checks\"."
---

# verify

Report only what actually ran. A skipped check is reported as skipped, with the
reason, never as passed.

## 1. Project checks

Run the commands in the profile's **Checks** section, in its order (cheapest first),
respecting its conditions ("when Markdown changed", "when routes changed"). Without a
Checks section, run the package scripts that are clearly checks (format, lint, types,
tests, build) and say that's what you did.

On a failure: when called from `build`, fix it and run that check again; otherwise
report it with the first useful lines of output.

## 2. In the app

When the change affects what a person sees or does, follow the profile's **Verify in
the app** section:

- run the app and walk through the changed wright, including the failure paths (empty
  input, errors, slow network where it matters);
- use the keyboard alone through every changed control; focus must stay visible;
- check desktop and mobile widths, and every language the project ships;
- for generated output (feeds, sitemaps, metadata, emails), read the output itself.

## 3. Review, sweep, screenshots

- Run the `review` skill on the diff.
- If the change fixed something that could exist elsewhere, run the `sweep` skill.
- If anything visible changed, run the `screenshots` skill.

## 4. Result

A short table: each check, and whether it **passed**, **failed** (with the reason) or
was **skipped** (with why). Then anything that can't be checked here (a real device, a
production-only service, an email inbox) with the exact step that would check it.

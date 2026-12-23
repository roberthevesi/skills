---
name: services
description: "Change an outside service safely. Use when the user says \"rotate the token\", \"add an alert in…\", \"set up X in Cloudflare/Sanity/Google/GitHub\", or a task needs a provider setting changed (an alert, a DNS record, a token, a webhook, a team member). Snapshot first, show the exact change, apply the smallest one, read it back, and update the secrets inventory and runbook."
---

# services

Outside services are shared and often production. Changes there are not reviewed in a
pull request, so this skill is the review.

## 1. Know the service

Read the profile's **Services** section: the providers, which account and project each
environment uses, naming rules, the secrets inventory and the runbook. Read the
**Permissions** section: what may change without asking.

## 2. Snapshot

Read the current setting and keep it (as text in the session or the issue, never with
secret values). Check what access you have: a read-only connection can't apply the
change, so plan the user's part instead.

## 3. Propose

State exactly what will change, where (account, project, environment) and why:

- follow the naming rules (for example an environment suffix on every per-environment
  resource);
- cover every environment the change belongs to, or say why one is excluded;
- choose the smallest change that does the job; prefer least privilege for tokens.

If the profile reserves this change for the user, or the change affects production,
ask for an explicit yes in chat before applying.

## 4. Apply and read back

Apply it with the provider's tool, API or console. Then read the setting back and
compare it with the proposal. A change isn't done until the read-back matches.

## 5. Record

- Update the secrets inventory (names, owners, expiry dates; never values) and the
  runbook the profile names.
- Post a `wright: services` comment on the issue (format: the `scope` skill's comment
  templates): before, after, how it was verified.

## Never

- Enter passwords, one-time codes or payment details; accept terms; start trials or
  paid plans. Hand those steps to the user as an exact click-by-click list, then
  continue with everything else.
- Print or paste secret values anywhere.

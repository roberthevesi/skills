---
name: document
description: "Update every document a change made untrue (decision records, specs, runbooks, user or editor guides, the status page, the docs index) and turn open work into issues instead of notes. Use after building or before merging, and when the user says \"update the docs\", \"write this down\" or \"record this decision\"."
---

# document

Documents describe how things are now. Open work belongs in issues.

## 1. Find what changed

From the diff and the session: new or changed behaviour, configuration, commands,
environment variables, operational steps, editor-facing behaviour, and any durable
decision made.

## 2. Find the documents

Use the profile's **Docs** section: it maps each kind of document to its place and
rule. Without it, search the repository for every document that mentions what changed
(names of functions, commands, settings, pages) and update those, plus the README.

Typical kinds:

- **Decision record:** for a durable decision with alternatives (copy the project's
  template, next number, add it to the index).
- **Spec:** how a feature works now.
- **Runbook:** setup, deploy, incident and recovery steps.
- **Guide** for users or editors: written for them, without jargon.
- **Status page:** snapshot facts only, never task lists.
- **Index:** every new document gets a line.

## 3. Update

- Record only what was verified; mark anything unverified as such.
- Remove or rewrite notes that are no longer true (a "known issue" that was fixed, a
  "TODO" that was done).
- Never write secrets; name where they live.
- New configuration goes into the example configuration with placeholders.

## 4. Open work

Every follow-up, open question or known gap becomes an issue through the `scope` skill,
not a sentence in a document.

## 5. Report

List each document changed and the one-line reason, and each issue filed.

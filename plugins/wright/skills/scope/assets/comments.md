# wright issue comments

Every wright skill that changes a task's state posts one comment on its issue. The
comments share these templates so that later sessions, and `start` and `checkpoint`
in particular, can find and read them.

- The first line is the heading, in bold, exactly as below: `**wright: build**`.
- Keep each field to a few lines. Leave out a field that has nothing in it.
- **Status** and **Next** always come last, so a reader can skim the end of a comment.
- Status values: `ready to design`, `ready to build`, `in progress`, `paused`,
  `waiting on <person or label>`, `done`.

## wright: plan

```markdown
**wright: plan**

**Approach:** two or three sentences.
**Changes:** by area, with real paths.
**Tests:** what proves it works, and where the tests go.
**Documents:** the documents that change.
**Screens:** pages or components whose look changes.
**Risks:** what could break, and how to undo it.
**Cost:** limits this uses, if any.
**Needs design:** yes or no.
**Approval:** approved by the user on <date> | not yet approved.

**Status:** ready to design | ready to build
**Next:** the exact command, for example `/wright:build #N`
```

## wright: design

```markdown
**wright: design**

**Chosen:** the option, in one or two lines, with its screenshots.
**Rules:** the design rules it follows, and any it deliberately breaks.
**For build:** what to take from the prototype, and what to do properly instead.
**Prototype branch:** the branch name. Never merged.

**Status:** ready to build
**Next:** `/wright:build #N`
```

## wright: build

A short plan at the start (small, clear work), progress entries while the user is away,
and one final comment.

```markdown
**wright: build** (plan)

1. The change, in one line.
2. How it will be checked.
3. What it will not touch.
```

```markdown
**wright: build** (progress)

**Done:** the step just finished.
**Decided without you:** each choice taken as the recommendation, and why.
**Next:** the next step.
```

```markdown
**wright: build**

**Done and verified:** what changed, with the pull request link.
**Not verified:** what couldn't be checked here, and how to check it.
**Requests:** each item the user asked for: done, or not done and why.
**Screenshots:** where they are, and which were reviewed.
**Follow-ups:** new issues filed.

**Status:** done | waiting on <person or label>
**Next:** the exact command, if any.
```

## wright: checkpoint

```markdown
**wright: checkpoint**

**Done:** what is finished and verified.
**In progress:** what is half-done, the branch, and the exact file and step.
**Helpers:** any that were running, and their branches.

**Status:** paused
**Next:** the next concrete step.
**Resume with:** the exact command, for example `/wright:build #N`
```

## wright: decide

Use this only when the issue body belongs to someone else; otherwise keep the same
entries in a **Decisions (settled)** section of the body.

```markdown
**wright: decide**

**Decisions (settled):**
- <decision>: <option chosen>. Why: <one line>. Chosen by the user on <date> | taken as
  the recommendation while the user was away, open to revisit.

**Open questions:** any left for the user.
```

## wright: research

```markdown
**wright: research**

**Question:** in one sentence, and what the answer decides.
**Answer:** one or two sentences.
**Evidence:** each fact with its source link and the date read.
**Unknown:** what the sources don't settle, and how to settle it.
**Recommendation:** what to do.
```

## wright: debug

```markdown
**wright: debug**

**What broke:** in plain words.
**Why:** the cause, with the evidence.
**Why it wasn't caught:** the missing test or check.
**Prevented by:** the test or check added, and any sweep done.
```

## wright: services

```markdown
**wright: services**

**Change:** what changed, where (account, project, environment) and why.
**Before:** the setting as it was, without secret values.
**After:** the setting as read back.
**Recorded in:** the secrets inventory or runbook entries updated.
```

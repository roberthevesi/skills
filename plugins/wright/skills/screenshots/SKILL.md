---
name: screenshots
description: "Capture high-resolution before-and-after screenshots of every page or component a change affects, at desktop and mobile size, with hover and focus states, and check each image before sending it. Use after any visible change, during design and review, and when the user says \"show me\", \"before and after\", \"render it\" or \"send screenshots\"."
---

# screenshots

Images the user will look at closely, often on a phone. Low-resolution or unchecked
captures are worse than none.

## Settings

From the profile's **Verify in the app** section: the capture command or tool, the
widths (default 1440 and 390 pixels), the pixel density (default 2x), the languages, the
"before" source (usually a deployed environment, with its access headers) and the
"after" source (usually the local app). Without the section, use the defaults, a
headless browser such as Playwright, and the default branch running locally as
"before".

## 1. Work out what changed

From the diff, list the pages and components whose look could change, including the
ones reached through shared components and styles. For each, note the states worth
showing: default, hover, focus, open, empty, error.

## 2. Capture

- The same page, size, language and state for before and after.
- Hover and focus with a real pointer and keyboard, not by faking styles.
- Wait for fonts, images and animations to settle; dismiss nothing that a visitor would
  see (if a banner covers the change, capture with and without it).
- Crop to the changed region when the page is long; keep one full-page capture when
  the layout changed.
- Save images in a scratch folder, never in the repository.

## 3. Pair them

Put each before and after side by side with labels (page, size, language, state). One
image per comparison.

## 4. Check every image

Open each image before sending it. Look for: blank or half-loaded pages, wrong page,
login walls, cut-off content, layout shifts, text overflow, misaligned rows. Retake
any bad capture.

Also compare pages the change was **not** meant to affect: if any of them changed,
report it as a possible regression.

## 5. Deliver

Send the images if your agent can send files; otherwise give their paths. Say which
ones you reviewed and anything that looked wrong.

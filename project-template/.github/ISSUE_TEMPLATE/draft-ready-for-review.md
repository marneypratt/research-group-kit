---
name: Draft ready for review
about: Complete this checklist before a full draft goes to your advisor
title: "Draft ready for review: [draft name], [date]"
labels: ["draft review"]
---

**Draft:** [link to the Overleaf project or PDF]
**What I most want feedback on:** [one or two sentences]

## AI referee review

- [ ] Wrote my own list of the paper's three biggest weaknesses first
- [ ] Ran the AI referee review (critique only, no rewritten text) using `notes/ai_referee_prompt.md`, with no raw data, partner-confidential material or confidential referee reports
- [ ] Decided myself which points are valid
- [ ] Summary of what the review caught and what I changed (a few lines, below or linked):

## Reproducibility check

- [ ] Ran `run_all.sh` from raw data on a clean setup
- [ ] Reviewed the code for bugs (AI review is fine; I checked every change before committing), and any AI-written analysis code passed a check on simulated data
- [ ] Every number, table and figure in the draft matches the current files in `output/`
- [ ] Every citation checked against the reference manager
- [ ] "Map from paper to code" and "AI use in this project" in the README, and `DECISIONS.md`, are up to date
- [ ] Tables and figures inserted (Word) or copied into the paper repo (LaTeX) unchanged from `output/`, and numbers in the text checked against `output/tables/in_text_numbers.csv`
- [ ] Code and outputs pushed
- [ ] If this draft is going to a journal: ran the AI replication check (`notes/ai_replication_prompt.md`), as a reviewer's AI tool would, and fixed what it found

## Thinking memo and disclosure

- [ ] My latest weekly update covers this draft, and its three questions are linked here:
- [ ] Or, if no update covers it: half-page thinking memo in my own words, not edited by AI (from `notes/thinking_memo_TEMPLATE.md`), saved in `notes/` and linked here:
- [ ] One line on how AI was used on the draft:

## Optional

- [ ] Swapped drafts with another student for peer review (who, and what changed):

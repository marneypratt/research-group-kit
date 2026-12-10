# Writing working documents

Working documents are the notes, analysis logs and memos inside a project: everything except the paper itself. They are the project's memory. Someone reopening the project after a long review round, a new RA, a coauthor or an AI tool should be able to act on them months later without anyone explaining them. If you explain your work more clearly out loud than on paper, the document needs more work.

## The standard

- **Conclusion first.** Each document and each section opens with its main finding or decision in one plain sentence. Then the reasons, then the details, then the evidence.
- **Bullets in complete sentences.** Use bullets to show the structure, but write each one as a full sentence. Clipped fragments that made sense to the author are unreadable a month later.
- **A formula for every key variable and model.** Prose is not enough: a reader must be able to see the actual numerator and denominator, the order of the transformations, and the unit (person, person-week, firm). A formula is what someone can check against the code.
- **Missing is not zero.** For every derived variable, say when it is missing (no denominator, for example nobody to interact with) and when it is zero (possible, but did not happen). Do not merge the two.
- **Do not drop rows quietly.** If rows are dropped, give the reason and show that the results hold with them back in.
- **Reasons a referee would accept.** Each choice that is not obvious gets a reason that would convince a referee, not only the team. Where a choice is arbitrary, pick a main version and treat the others as labeled robustness checks.
- **Evidence below the text.** Keep links, dates and file paths out of the sentences that carry the argument. Put them in a short list under the point they support, and use a quote block when the exact wording of a source matters.

## Where these documents live

- **Analysis rounds:** the project repo's `notes/analysis_log.md`, one entry per round, starting with the question and listing every specification run.
- **Decisions:** `DECISIONS.md`, confirmed decisions only, each with its reason and source ([workflow-and-ai-norms.md](workflow-and-ai-norms.md)).
- **Memos and handover notes:** the repo's `notes/` folder.

## Meetings, transcripts and AI summaries

- **Recording is optional** and needs everyone's consent each time. When a meeting is recorded, keep the transcript unedited in the project's shared drive folder; it is the record that summaries and decisions link back to.
- **An AI tool can draft the summary**, but the student checks it, and nothing in it counts as a decision until it is confirmed and added to `DECISIONS.md`.
- **Do not attribute views to named people** from an automatic transcript. Speaker labels are often wrong.

## Large tasks for AI tools

For a large or unclear task, such as rewriting a set of documents or running a batch of analyses, have the tool ask its questions and propose a plan first, check one sample, and only then let it do the rest. Then spot-check the later items as well as the first ones. A document that passes automated checks can still fail to explain anything, so read it.

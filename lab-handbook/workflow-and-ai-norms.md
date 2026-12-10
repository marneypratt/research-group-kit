# [Group name]: Research Workflow and AI Norms

## Why we are doing this

[Adapt this to your own voice.] Each of our projects will have one shared home for its code, data and drafts, a running project log, and a simple weekly rhythm, and we will all follow a few common norms for how we use AI in our research. As both students and advisors use AI to help draft emails, comments and responses, it gets harder to see what each of us actually thinks, where someone is stuck, and which choices in a draft are whose. The fix is to work closer to the material itself, with code, data and drafts in a place everyone on the project can open, and to make our own reasoning visible alongside whatever AI helps us produce.

AI is very useful for checking code, catching obvious weaknesses before a draft reaches the advisor, and keeping notes, and we should use it heavily for those things. The point of a PhD is to build your own research judgment, so the norms below are designed to protect that.

We will pilot this with one project for a term and adjust it together.

## Project setup

Every project gets one private repo in the group's GitHub organization with the same folder layout (see the project-template repo), so anyone in the group, or a new RA, can find things without asking. Each repo includes an `AGENTS.md` with the rules AI coding agents follow in it. Non-public data is processed only where it lives, usually a project folder on the university's research cluster ([where-code-runs.md](where-code-runs.md)). A piece of work with no code and no data, such as a literature review or an essay, can live on the shared drive alone until it gets some ([why-github-and-a-shared-drive.md](why-github-and-a-shared-drive.md)). The manuscript lives in Overleaf, synced to a separate private paper repo (`[group]-[short-project-name]-paper`), since Overleaf can only sync a whole repo; tables and figures are copied into it unchanged from the project repo's `output/` folder (see [github-basics.md](github-basics.md)).

| File type | Location | Who has access |
| --- | --- | --- |
| Code, de-identified data, outputs | Private repo in the group's GitHub organization | Student, advisor, named coauthors |
| Manuscript | Word in the project's Shared Drive folder, or Overleaf synced to the project's paper repo | Coauthors |
| Raw data with personal identifiers | University storage approved for high-risk data, per the IRB protocol | Only people listed on the protocol |
| Project log (weekly update issues, `DECISIONS.md`) and thinking memos (`notes/`) | The project repo | Student, advisor, named coauthors |
| Drafts for comment, slides, partner files | Lab Shared Drive, one folder per project | Project team |
| Literature | Group reference library | Whole group |

Two rules on data. Raw data with identifiers never goes into GitHub or a personal laptop folder that syncs to a consumer cloud, and stays out of AI tools unless the tool is approved for that data (AI norm 6 below). Every number in a draft must be produced by code in the repo, with no numbers typed in by hand.

## Writing the paper: Word or LaTeX

Pick one at the start of each project and record the choice in `DECISIONS.md`. Word is the default, since most of us and most of our coauthors use it. Use LaTeX on Overleaf when the coauthors work in LaTeX or the paper is heavy on math; setup is in [github-basics.md](github-basics.md). Either way, every number in the paper comes from code in the repo.

**In Word:**

- **One live file** in the project's Shared Drive folder (`[project]/paper/`), not in the repo and not emailed around. Coauthors comment and track changes in it.
- **Tables and figures come from code.** Have the scripts write tables in a form Word takes directly, such as `.docx` or `.rtf` (for example `modelsummary(..., output = "output/tables/t1.docx")` in R, `esttab using output/tables/t1.rtf` in Stata, or python-docx in Python), and figures as `.png` or `.pdf` at their final size. Insert them unchanged. After a rerun, replace them; never edit them by hand.
- **Numbers in the text:** have the analysis code write each number you quote in the text to `output/tables/in_text_numbers.csv`, and check the draft against it before it goes out.
- **Citations:** use the Zotero plugin for Word with the group library, so citations and the reference list come from Zotero.
- **Versions:** at each submission, save the submitted `.docx` and its PDF in the project's folder under `paper/submitted/`, and tag the repo.

## Project log

The project log replaces most email threads about a project, and it lives in the project repo, so everything about the project is in one place and AI tools can read it alongside the code. The student owns it. It has two parts:

- **Weekly update issues.** One issue per meeting, opened from the repo's "Weekly update" template. It opens with three questions in the student's own words, written without AI: what you now believe the main finding is, what you are least sure about, and where you disagree with the advisor or a coauthor. Only these are read together in the meeting, and AI tools never summarize them. Status, open questions with your best guess at each answer, and next steps follow, and status stays in the issue for reference. The advisor comments in the issue, the meeting notes go in as a comment, and the closed issues are the project's history.
- **`DECISIONS.md`.** The decision log: date, decision, why, alternatives considered, who decided. It is the part that pays off most over time, since a year from now it tells us, and the referees, why we chose a given sample, specification or outcome measure.

When the latest weekly update covers a draft, link it from the draft's review issue; it serves as the thinking memo. A separate thinking memo, in `notes/`, is needed only when no update covers the draft.

Analysis rounds go in the repo's `notes/analysis_log.md`, and every working document follows the standard in [working-documents.md](working-documents.md): conclusion first, a formula for every key variable, missing kept distinct from zero, and reasons a referee would accept.

## Main and branches

`main` is for work you are ready to discuss. Branches are for messy experiments: a half-built specification, an idea you may drop, code you have not cleaned up. Nobody, the advisor included, comments on a branch unless asked. Push experiments often, and do not tidy them before pushing; that only hides the work and slows you down. Research on transparency at work finds that people experiment more and learn more when some of their work is not under constant observation (Bernstein 2012). How to make a branch is in [github-basics.md](github-basics.md).

## Milestones

Each project has four to six milestones with target dates, set up as GitHub milestones in the project repo ([github-basics.md](github-basics.md)): for example "IRB approved", "Data collection done", "First full draft" and "Submitted to [conference], [month year]". Tasks that take more than a week get their own issue, attached to a milestone, so the milestone page shows how far along it is. There is no separate timeline to keep.

Review the milestones with the advisor at the start of each quarter. When a date moves, say so rather than changing it quietly, and record the new date and the reason in `DECISIONS.md`.

## Weekly rhythm

The meeting is for judgment calls; status updates happen in writing beforehand.

1. **By [6 pm] the evening before the meeting:** open this week's "Weekly update" issue (the three questions in your own words, status in three to five lines, your open questions with the most important first, next steps) and push to `main` the work you are ready to discuss.
2. **Pre-read when possible:** the advisor reads the issue ahead and comments when there is time. The meeting is designed to work without it.
3. **First five minutes of the meeting:** read the three questions together, silently. The student does not narrate them, and status stays in the issue.
4. **Rest of the meeting:** work through the open questions, starting with the one you are least sure about.
5. **Recording (optional, with everyone's consent each time):** the meeting may be transcribed so an AI summary can draft decisions and action items. Keep the transcript unedited in the project's shared drive folder ([working-documents.md](working-documents.md)).
6. **Within 24 hours after:** the student checks and corrects the AI-drafted notes, adds them to the issue as a comment, adds any decisions to `DECISIONS.md`, and closes the issue. The student, not the AI, is responsible for what goes in the log.

## AI use norms

Use AI as much as it helps, and be open about how you used it. These norms apply to the advisor as well, and they build on published lab AI policies and research on AI and learning (see "Further reading" at the end).

**A rule of thumb for what to hand to AI.** Use AI for a task when you could do the task yourself and check the result; if you could not, do it yourself first, even when that feels slow, since that is where the skill gets built. This follows Krishnan's "expertise before augmentation" principle, and it means the line moves as you gain experience.

1. **Disclose.** When you send a draft or a response to comments, add one line on how AI was used: the tool, what for, and how you checked it. Keep a running record in the project README so the paper's disclosure statement is easy to write.
2. **Write the three questions yourself.** Each weekly update opens with what you believe the main finding is, what you are least sure about, and where you disagree with your advisor or a coauthor, in your own words and unedited by AI. When your latest update covers a draft you are sending, it serves as the draft's thinking memo. Write a separate half-page thinking memo only when it does not.
3. **When responding to comments, say where you pushed back**, and why. For each big-picture comment, say whether you agree, partly agree or disagree (see "Feedback norms" below). Disagreement is welcome and useful.
4. **You own everything you submit.** Never use an AI-generated citation, number or quote you have not checked against the source; check citations against the reference manager, since an AI tool will confidently confirm references that do not exist. AI is never listed as an author. If you find an error in AI-assisted work after it has gone out, report it right away.
5. **Ask AI for critique and hints before answers.** When you are stuck or want feedback, ask for questions, hints or a critique, and write the fix yourself. Research on AI tutoring finds that this kind of guardrail protects learning, while asking for finished answers can leave people worse off once the tool is gone.
6. **No sensitive data in AI tools.** Raw data with identifiers, unpublished partner data and confidential referee reports stay out of AI tools unless the tool is approved for that data and the partner agreement allows it. Approved tools are listed in [data-and-security.md](data-and-security.md).

Where AI is very useful: reviewing and debugging analysis code (with AI-written analysis code first checked on simulated data with a known answer), checking that the paper's numbers match the outputs, a first-pass referee review of a draft, literature search followed by reading the key papers yourself (to pull details from papers, ask five to ten specific questions of the full text, since summaries of abstracts drop details that matter), line editing, and drafting meeting notes.

Where your own judgment has to lead: the research question, the identification strategy, interpreting results, and the framing and contribution.

## Before a draft reaches the advisor

Open a "Draft ready for review" issue in the project repo and complete its checklist: an AI referee review using `notes/ai_referee_prompt.md` (write your own list of the paper's biggest weaknesses first, then compare), a reproducibility check (run `run_all.sh` from raw data, review code for bugs, confirm every number matches the outputs, check citations against the reference manager), and a link to the weekly update that covers the draft, or a thinking memo if none does. Before a journal submission, also run the AI replication check in `notes/ai_replication_prompt.md`: reviewers and data editors increasingly use AI tools to rerun the analysis and trace every number in the paper, so it is worth finding the problems first.

## Feedback norms

- **Line comments go in the document** (Word, Google Docs or Overleaf), next to the text they are about.
- **Big-picture comments get their own issue.** The advisor opens one "Advisor comment" issue per big-picture comment on a draft (framing, identification, what the paper claims). The student responds in the issue, in their own words: agree, partly agree or disagree, why, and what changed. Close it once you have agreed what to do. This keeps each judgment call visible and separate from the line edits.
- **Big-picture feedback may come as a short voice memo or screen recording**, so students can hear which points matter most.
- **Peer review (encouraged, not required).** Swap full drafts with another student and give each other written comments before a draft goes to the advisor, especially when you work on related topics or methods.
- **Shared resources.** Add useful papers to the group library, and methods notes and reusable code to this handbook.

## Pilot plan

| Week | Step |
| --- | --- |
| 1 | Set up the repo, README, `DECISIONS.md` and the first weekly update; move sensitive data to approved storage |
| 2 to 3 | Run the weekly rhythm, with the three questions in each update |
| 4 to 6 | First AI referee review and reproducibility check on a full draft |
| 7 | Short check-in: what is working, what is overhead, what to drop, and whether anyone is tidying work before pushing it |
| 8 to 10 | Adjust, then roll out to the rest of the group |

## Expectations, both ways

Write down what students can expect from the advisor and what the advisor expects from students (meeting frequency, turnaround time on drafts, authorship order, how disagreements are raised), and keep to it. Lab manuals that do this tend to build trust, because students can see the advisor holding to what was written.

## Further reading

- Aly, M. (2018). The key to a happy lab life is in the manual. *Nature* 561: 7. Lab manual: https://github.com/alylab/labmanual
- Bastani, H., et al. (2025). Generative AI without guardrails can harm learning: Evidence from high school mathematics. *PNAS* 122(26). https://doi.org/10.1073/pnas.2422633122
- Bernstein, E. S. (2012). The transparency paradox: A role for privacy in organizational learning and operational control. *Administrative Science Quarterly* 57(2): 181–216. https://doi.org/10.1177/0001839212453028
- Bjärkefur, K., et al. (2021). *Development Research in Practice: The DIME Analytics Data Handbook.* World Bank. https://worldbank.github.io/dime-data-handbook/
- Gentzkow, M., and J. M. Shapiro (2014). *Code and Data for the Social Sciences: A Practitioner's Guide.* https://web.stanford.edu/~gentzkow/research/CodeAndData.pdf
- Gureckis, T. (2026). Lab AI Policy. https://todd.gureckislab.org/2026/03/06/genaipolicy
- Korinek, A. (2023 and updates). Generative AI for Economic Research. *Journal of Economic Literature* 61(4). Updates at https://www.genaiforecon.org
- Krishnan, A. (2026). Expertise before augmentation: a practical guide to using generative AI during research training. https://doi.org/10.5281/zenodo.18452319
- Schuck Lab. AI Policy. https://schucklab.gitlab.io/ai-policy.html
- Social Science Data Editors. Template README for social science replication packages. https://social-science-data-editors.github.io/template_README/

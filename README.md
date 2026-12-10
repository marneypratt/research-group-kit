# Research Group Kit: Advising PhD Students When Everyone Uses AI

A free, adaptable set of templates for running a research group in which faculty and doctoral students both use AI every day. It includes a project template repo, an internal lab handbook, and a set of norms for AI use, all designed to keep students' own research judgment visible and growing while letting AI take on the checking, debugging and note-taking that used to eat up everyone's time.

Created by Chuck Eesley (Professor, Management Science and Engineering, Stanford University). Free to use and adapt under CC BY 4.0.

## Why I made this

For most of my career my work with doctoral students has moved through email and weekly meetings, and that worked reasonably well until both my students and I started using AI to help draft emails, comments and responses to comments. At that point I noticed that it was getting harder for me to see what a student actually thought, where they were stuck, and which choices in a polished draft were theirs, and I suspect many advisors have had the same experience. For instance, a response to my comments would come back well written and agreeable on every point, and I could not tell whether the student had been persuaded or had simply asked an AI to address each comment, so I ended up spending my time on polish when I would much rather spend it on the hard judgment calls in their research.

In my view the fix has two parts. The first is to work much closer to the material itself, with each project's code, data and drafts in one shared place the advisor can open directly. The second is to make students' own reasoning visible alongside whatever AI helps them produce, with a few simple and explicit norms that apply to the advisor as well. Let me be clear that I think AI is extremely useful for research, and the norms here encourage students to use it heavily for code review, reproducibility checks and a first-pass referee review before a draft ever reaches the advisor. The goal of a PhD is to build your own research judgment, though, and the kit is designed to protect that.

We are piloting this in my own group with one project for a term, and I will update the kit as we learn what works and what turns out to be overhead.

## What is in the kit

**`project-template/`** is the standard structure for every research project, meant to become a GitHub template repo. It comes with a small worked example in base R, with fake data, a cleaning script, a regression that writes a table and the numbers quoted in the text, and a figure, so `run_all.sh` runs end to end the moment you copy it. It includes a README with a map from every table and figure in the paper to the script that produces it, a "Weekly update" issue template that serves as the project log and opens with three questions the student answers in their own words, an "Advisor comment" issue template for big-picture comments (one per comment, with an agree, partly agree or disagree response), a `DECISIONS.md` decision log for confirmed decisions only (the part that pays off most when a referee asks two years later why you chose a particular specification), an analysis log with one entry per round that states its question before anything is run, a `.gitignore` that keeps raw data and credentials out of the repo, a half-page "thinking memo" template for drafts no weekly update covers, an AI referee review prompt, an AI replication check prompt that reruns the analysis the way a reviewer's AI tool would, and a "Draft ready for review" checklist that appears under the repo's Issues tab, and a short pull request template for checking code changes. An `AGENTS.md` file (with a `CLAUDE.md` that points to it) gives AI coding agents the group's rules for working in the repo: never read raw or identifiable data, print aggregates only, and leave every change for a person to review before it is committed.

**`lab-handbook/`** is an internal wiki for the group, covering onboarding, the full workflow and AI norms, a one-page summary of how the group works, GitHub basics for students new to Git, a page on working with undergraduate and masters RAs (scoping, supervision, data access, credit and handover), data and security rules, a page on writing working documents that still make sense months later (conclusion first, a formula for every variable, missing kept distinct from zero), a page on where data lives and code runs (a project folder on the university's research cluster, with optional fake data for laptop work), a page explaining why code goes in GitHub and documents on a shared drive (and not in Dropbox, or in one place with an `AGENTS.md` and a wiki), and starter pages for methods notes, field partners and writing resources.

The core norms, in brief:

1. Each project has one shared home for code, de-identified data and drafts, with identifiable data kept in storage approved for it and never on GitHub or in AI tools.
2. A short weekly update, posted as an issue in the project repo the evening before each meeting, replaces most email threads. It opens with three questions in the student's own words (what they believe the main finding is, what they are least sure about, and where they disagree), and meetings open with five minutes of reading those together (since most advisors, me included, rarely have time to pre-read).
3. Students disclose in one line how AI was used on a draft, and say where they pushed back on comments and why, in a separate issue for each big-picture comment. `main` holds work ready to discuss, and branches hold messy experiments nobody comments on unless asked.
4. Before a full draft reaches the advisor, students run an AI referee review and a reproducibility check, and are encouraged (though not required) to swap drafts with another student.

## How this relates to other resources

This kit builds on a lot of good existing work, and I would very much encourage people to read these directly. Public lab manuals have a long tradition, with Mariam Aly's ([Nature column](https://www.nature.com/articles/d41586-018-06167-w), [manual](https://github.com/alylab/labmanual)) as the best-known example, and several labs have now published AI policies, including [Todd Gureckis's](https://todd.gureckislab.org/2026/03/06/genaipolicy) and the [Schuck Lab's](https://schucklab.gitlab.io/ai-policy.html). Arjun Krishnan's [expertise before augmentation guide](https://doi.org/10.5281/zenodo.18452319) is in my view the clearest framework for deciding which tasks trainees should hand to AI, and [Bastani et al. (2025)](https://doi.org/10.1073/pnas.2422633122) give field-experimental evidence that guardrails matter for learning. On the project side, the template draws on Gentzkow and Shapiro's [Code and Data for the Social Sciences](https://web.stanford.edu/~gentzkow/research/CodeAndData.pdf), the World Bank's [DIME Analytics Data Handbook](https://worldbank.github.io/dime-data-handbook/), and the Social Science Data Editors' [template README](https://social-science-data-editors.github.io/template_README/). For AI use cases in economic and management research, Anton Korinek's [JEL article and its regular updates](https://www.genaiforecon.org) are the standard reference.

What I have tried to add is a focus on the advising relationship itself, with norms that apply to the advisor as well as the student and that are designed to keep students' own reasoning visible, and a working template repo and handbook that a group can adopt in an afternoon.

## How to use it

1. **Get a copy.** Download the repo as a zip (**Code**, then **Download ZIP**) and unzip it. It contains two folders, `project-template/` and `lab-handbook/`, which become two separate repos in step 4.
2. **Choose where your group's repos will live.** If your university offers an enterprise GitHub, I would use it, since it usually comes with data approvals and keeps repos with the group after students graduate. Otherwise a free GitHub organization for the group works well.
3. **Replace the placeholders** in both folders, including the handbook link in `project-template/AGENTS.md`: `[Group name]`, `[group]` (a short lowercase prefix for repo and team names), `[advisor]`, `[senior student]` (who reviews the handbook each quarter), `[ORGANIZATION]`, `[6 pm]` (the log deadline before meetings), and the bracketed setup steps in `lab-handbook/onboarding.md`. Placeholders such as `[student]`, `[journal]` and `[Project title]` are filled in per project, so leave them. Please also rewrite the "Why we are doing this" section of `lab-handbook/workflow-and-ai-norms.md` in your own voice, since students will read it as coming from you.
4. **Create two private repos for your group**, one from each folder. In the organization, create two empty private repos (for example `[group]-project-template` and `[group]-handbook`), then push each folder's contents from your computer, either with GitHub Desktop (File, then Add local repository, then Publish) or from the command line:

   ```
   cd project-template
   git init -b main
   git add .
   git commit -m "Project template"
   git remote add origin https://github.com/[ORGANIZATION]/[group]-project-template.git
   git push -u origin main
   ```

   Repeat for `lab-handbook`. Avoid uploading through GitHub's website, which can leave out hidden files such as `.gitignore` and the `.github/` folder that holds the review checklist. Finally, mark the project template as a template repo (Settings, then General, then Template repository).
5. **Pilot with one student and one empirical project for a term** before rolling it out to everyone, and adjust what does not fit your field or your group.

Everything here was written with empirical social science in mind (field experiments, surveys and administrative data), so people in other fields will probably want to adapt the project structure and the referee checklist.

## Feedback and contributions

I would very much like to hear how other groups adapt this. Please open an issue with suggestions, or share what you changed and why, and I will fold the most useful ideas back into the kit.

## Acknowledgments

Thank you to Lynn Wu and Justin Frake for suggestions that made the kit better.

## License and citation

Licensed under the Creative Commons Attribution 4.0 International License (CC BY 4.0). You are free to share and adapt the material for any purpose, including in your own group's materials, as long as you give appropriate credit. See [LICENSE.md](LICENSE.md).

Suggested citation: Eesley, Chuck (2026). *Research Group Kit: Advising PhD Students When Everyone Uses AI.* GitHub repository.

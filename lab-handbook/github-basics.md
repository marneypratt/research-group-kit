# GitHub basics for our group

You do not need to be a Git expert. This covers what you need day to day.

## Naming

Repos are named `[group]-[short-project-name]`, lowercase with hyphens, for example `smithlab-platform-entry`. The paper repo synced with Overleaf adds `-paper`, for example `smithlab-platform-entry-paper` (see Overleaf below). The prefix keeps the group's repos easy to find in a shared university organization.

## Two ways to work

**Easiest: GitHub Desktop** (desktop.github.com). Sign in with your GitHub account, clone the repo, edit files as usual, then write a short message and click **Commit** and **Push**.

**Command line:**

```
git clone https://github.com/[ORGANIZATION]/REPO.git
cd REPO
# ...edit files...
git add .
git commit -m "Short description of what changed"
git push
```

Run `git pull` before you start work each day so you have your coauthors' latest changes.

## Habits that help

- **Commit small and often** with messages that say what changed and why ("Add district fixed effects to main spec", not "update").
- **Run `run_all.sh` before pushing results** that will go into a draft, so the outputs in the repo always match the code.
- **Push before each weekly meeting** so your advisor sees your current code and outputs.
- **`main` is for work ready to discuss; branches are for messy experiments.** Start one with `git checkout -b try-new-spec` (or Branch > New branch in GitHub Desktop) and push it as often as you like without tidying it. Nobody comments on a branch unless you ask. When the work is ready to discuss, open a pull request to merge it into `main`. The reasons are in [workflow-and-ai-norms.md](workflow-and-ai-norms.md#main-and-branches).
- **Never commit raw or identifiable data, passwords or API keys.** The template's `.gitignore` blocks the common cases, but check `git status` before committing. If something sensitive is committed by mistake, tell your advisor right away; deleting it in a later commit does not remove it from the history.

## Issues: weekly updates, draft reviews and advisor comments

Weekly updates, draft reviews and big-picture advisor comments are GitHub issues in the project repo. Open one from the repo's **Issues** tab > **New issue** and pick the template ("Weekly update", "Draft ready for review" or "Advisor comment"). Tick boxes, comment and close it on github.com or in the GitHub mobile app; GitHub Desktop does not handle issues. Mention someone with `@username` to notify them.

**Milestones.** In the repo, go to **Issues** > **Milestones** > **New milestone** and give it a title, a due date and a one-line description. To attach an issue to a milestone, open the issue and pick the milestone in the right-hand sidebar.

## Overleaf

For papers written in LaTeX ([workflow-and-ai-norms.md](workflow-and-ai-norms.md) covers choosing between Word and LaTeX). Overleaf can only sync with a whole GitHub repo, not a folder inside one, so each project's paper lives in its own small repo, `[group]-[short-project-name]-paper`, next to the project repo.

**Set up once per project:**

1. **Link your accounts.** In Overleaf, go to Account Settings and link your GitHub account. GitHub sync needs an Overleaf premium plan (individual, group or institutional); ask your advisor if yours does not have it.
2. **Make sure the organization allows Overleaf.** Overleaf can only reach an organization's private repos after the organization approves the Overleaf app. An organization owner does this once on GitHub, under the organization's Settings > Third-party Access > OAuth app policy, by reviewing and approving Overleaf. Members can request approval when they first connect.
3. **Create the paper repo.** Create the project in Overleaf, then go to Menu > Sync > GitHub and create a new GitHub repository from the project, in the [ORGANIZATION] organization, set to **Private**, with `-paper` on the end of the name. Overleaf cannot link an existing project to an existing repo, and the link cannot be changed later, so check the name and owner before you confirm.
4. Add the [group] team to the paper repo, the same way as for the project repo.
5. Put the paper repo's link in the project repo's README and `paper/README.md`.

**Getting tables and figures into the paper:** after you rerun the analysis with `run_all.sh`, copy the `output/tables/` and `output/figures/` folders from the project repo into the paper repo unchanged (in Finder or File Explorer, or from the project repo folder with `cp -R output/tables output/figures ../REPO-paper/`). Commit and push the paper repo, then pull the changes into Overleaf from Menu > Sync > GitHub. In the .tex, use `\input{tables/t1.tex}` and `\includegraphics{figures/fig1.pdf}`. Never edit the copied files or type numbers into the .tex by hand; if a number is wrong, fix the code, rerun it and copy again.

Sync does not happen automatically: pull in Overleaf after you push, and push from Overleaf before others pull. Keep the paper repo under about 100 MB, and commits under about 100 files.

**If sync is not available:** Overleaf's GitHub sync works only with github.com. If your university's enterprise GitHub is self-hosted on its own web address, or your Overleaf plan has no GitHub sync, skip the paper repo and upload the same folders to the Overleaf project directly (Upload) instead. Overleaf keeps the paper's history.

## AI coding tools

AI tools such as Claude Code can review code, find bugs, and check that the paper's numbers match the outputs. Before pointing one at a repo:

- Make sure the repo, and anything else on your computer it can reach, contains no identifiable or partner-confidential data.
- Review every change it proposes before committing, and say in your draft's AI disclosure how you used it.

Every repo started from the template has an `AGENTS.md` file, the instructions most coding agents read when they start work in a repo, and a `CLAUDE.md` that points to it for Claude Code. It carries the group's rules for agents: never read raw or identifiable data, print aggregates only, do not commit or push unless asked, never edit outputs or raw data by hand, and say what was changed and run. Fill in its last section with your project's own rules, such as where the data lives and how the pipeline runs, and keep it current. Rules go in `AGENTS.md` only, so every tool reads the same ones. Why the file goes in the repo and not in a drive folder is in [why-github-and-a-shared-drive.md](why-github-and-a-shared-drive.md).

## Large files

Keep each repo under 1 GB and each file under 100 MB. Large de-identified data goes in approved storage, with its location noted in `data/raw/README.md`, or in Git LFS if the team agrees.

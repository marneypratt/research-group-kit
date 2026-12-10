# Instructions for AI coding agents

This is a research project repo in [Group name]. These instructions apply to any AI agent working here: Claude Code, Codex, Copilot, Cursor or another tool. `CLAUDE.md` points here. The person running the agent is responsible for everything it does, and the group's rules are in the lab handbook ([link to the group handbook]).

Project-specific rules go in the last section of this file. The project lead owns this file: keep it current, and prune it each quarter so it does not fill up with rules nobody remembers the reason for.

## Read first

- `README.md`: what the project is, where the data lives, how to reproduce the results, and the map from each table and figure to the script that produces it.
- `DECISIONS.md`: why the sample, specifications and measures are what they are. Do not change an analysis choice recorded there without saying so.
- `code/README.md`: coding conventions.

## Data: rules that are never relaxed

- **Do not open, read, print, summarize or copy raw data.** Raw data lives outside the repo, at the path set in each person's `paths_local` file, and only scripts in `code/01_clean/` read it. Do not open those files, or any file that may hold identifiable or partner-confidential data, wherever it is. If a task seems to need it, stop and ask.
- **If the repo has fake data in `data/sample/`, test code on it.**
- **Never add data files to git.** Do not use `git add -f`, and do not edit `.gitignore` to let data or `paths_local` files through.
- **Print aggregates only.** Code you write or run must not print individual rows of non-public data (no `head()`, `print(df)`, `list` or `browse` on it). Report coefficients, sample sizes and tabulations without small cells.
- **No credentials** in code, prompts, logs or commits. Keys go in a `.env` file, which is never committed.
- If you are unsure whether something is sensitive, treat it as sensitive and ask.

## Working in this repo

- **Do not commit or push unless asked.** Leave changes for the person to review, or work on a branch and open a pull request. Never force-push or rewrite history.
- **Every number in the paper comes from code.** Do not edit tables, figures or anything else in `output/` by hand; change the script and rerun it. `run_all.sh` reruns the whole pipeline.
- **Never edit raw data.** Scripts write only to `data/clean/` or `output/`.
- **Follow `code/README.md`:** relative paths from the repo root, random seeds set, and a header in each script giving what it does, its inputs and its outputs.
- **Keep the README's paper-to-code map current** when you add or rename a script that produces a table or figure.
- **Only confirmed entries in `DECISIONS.md` are decisions.** Proposals in issues, notes or transcripts are not. Add entries only when asked, newest first; never edit or delete old ones except to mark them superseded, and never invent a reason that was not recorded.
- **For a large or unclear task, ask and plan first.** Ask the questions you need answered, propose a plan, do one sample section for the person to check, and only then do the rest.
- **Results:** follow `notes/analysis_log.md`. State the question before running anything, record every specification you run, and never present a result as current unless it came from the current code and data.
- **Do not write or edit thinking memos** (`notes/thinking_memo_*`), and do not draft, summarize or rewrite the three questions at the top of a weekly update issue. They are the author's own words, unedited by AI.
- **Never invent a citation, number or quote.** Flag anything you could not check against its source.

## When you finish

Say what you changed, what you ran, and what you could not check, so the person can review it before committing.

## Project-specific rules

- [Where the data lives and how the code reaches it]
- [How to run the pipeline if it is not `run_all.sh`, for example on a cluster]
- [Anything an agent must not touch]

# AI replication check prompt

Reviewers and journal data editors increasingly use AI tools to rerun and check the analysis behind a paper. Run this check yourself before submission, so you find the problems first.

How to run it:

- Start a fresh session with no memory of the project, and give the agent only the repo and the paper, as a reviewer's tool would get them.
- Run it where the data lives, using an approved AI account (on the research cluster for non-public data). Where the data cannot be shared, run it on the fake data in `data/sample/` instead, which tests whether the code runs end to end.
- Do not include partner-confidential material or confidential referee reports.

---

You are checking whether a research paper can be reproduced from its replication materials. The repo and the paper are attached. Using only the instructions in `README.md`:

1. Set up the software and run the pipeline (`run_all.sh`). Report every step that failed or needed a fix that is not documented.
2. For every table, figure and number quoted in the text, find the script and output file that produce it, using the README's paper-to-code map. List each one as matched, mismatched (give both values) or untraceable.
3. List anything in the paper that no script produces.
4. List the choices in the code that are not explained in `README.md`, `DECISIONS.md` or `notes/analysis_log.md` and that a referee would question.
5. Do not change any files. Report only.

---

Afterward, fix what it found, rerun the check, and note in the analysis log what it caught and what you changed.

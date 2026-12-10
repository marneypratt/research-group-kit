# [Project title]

**Team:** [student], [advisor], [coauthors]
**Target venue:** [journal]
**Status:** [design / data collection / analysis / drafting / under review / R&R]
**Project log:** weekly update issues (Issues tab, label `weekly-update`), [DECISIONS.md](DECISIONS.md) and the [analysis log](notes/analysis_log.md)
**Paper:** [Word file in the Shared Drive, or the Overleaf project and its -paper repo]
**Drive folder:** [link to the project's folder on the group's shared drive]

This README is written so that it can grow into a journal replication package. Its sections follow the [template README for social science replication packages](https://social-science-data-editors.github.io/template_README/) endorsed by the AEA and other journals' data editors.

## Overview

Two or three sentences: what the code does, which data sources it combines, how many tables and figures it produces, and roughly how long a full run takes.

## Research question

One or two sentences.

## Data availability and provenance

For each data source:

| Source | Provider and citation | How access was obtained | Can it be shared? | Risk level | Location |
| --- | --- | --- | --- | --- | --- |
| | | | | Low / Moderate / High | (location only for restricted data; see `data/raw/README.md`) |

Only data at risk levels your university approves for GitHub may be in this repo (often Low and Moderate only).

- **Sources:** what, from whom, dates collected, and how access was obtained
- **Raw data location:** where the raw data is stored (location only; see `data/raw/README.md`)
- **Risk classification:** [Low / Moderate / High]. Only data at risk levels your university approves for GitHub may be in this repo (often Low and Moderate only).
- **IRB protocol:** [number]
- **Pre-registration:** [link, or "not pre-registered"]
- **Data use agreements:** [partner, and any terms that affect sharing or AI use]

## Computational requirements

- **Software and versions:** [R/Stata/Python version and every package with its version; a lock file if possible]
- **Hardware used:** [OS, memory, anything unusual]
- **Approximate run time:** [minutes or hours for a full run]

## How to reproduce

**Where it runs:** [laptop / research cluster / secure platform]. Non-public data is processed only where it lives (see `data/raw/README.md`).

Run `run_all.sh` from the repo root. It runs, in order:

1. `code/01_clean/` to produce `data/clean/` from `data/raw/`
2. `code/02_analysis/` to produce `output/tables/`
3. `code/03_figures/` to produce `output/figures/`

No manual steps. Every number in the paper must come from a script in this repo, with nothing typed in by hand.

**Worked example.** The template ships with a small example in base R (no packages needed): fake data in `data/sample/sample.csv`, a cleaning script, a regression that writes Table 1 and `in_text_numbers.csv`, and a figure. Run `bash run_all.sh` to see the whole pipeline work, then replace the example scripts with your own.

## Map from paper to code

| Table/Figure | Script | Output file |
| --- | --- | --- |
| Table 1 | code/02_analysis/01_main_model.R | output/tables/t1_main_model.csv |
| Figure 1 | code/03_figures/01_fig_outcome.R | output/figures/fig1_outcome_by_group.png |

## AI use in this project

Keep a running record here (it makes the paper's disclosure statement easy to write): which tools were used for what, and how outputs were verified.

| Date | Tool | Used for | How it was verified |
| --- | --- | --- | --- |
| | | | |

## Repo settings checklist (delete once done)

- [ ] Repo is **Private** and owned by the organization, not a personal account
- [ ] [group] team added under Settings > Collaborators and teams
- [ ] Paper set up and linked above and in `paper/README.md`: a Word file in the project's Shared Drive folder, or, for LaTeX, a paper repo created from Overleaf (Menu > Sync > GitHub), Private, in the organization, with the [group] team added
- [ ] `data/raw/README.md` filled in with the raw data location and risk classification
- [ ] For non-public data: project folder set up on the research cluster (or secure platform). Optional: fake data in `data/sample/` for laptop work
- [ ] Project folder created on the group's shared drive and linked above
- [ ] Last section of `AGENTS.md` filled in with this project's rules for AI agents
- [ ] Four to six milestones set under Issues > Milestones, each with a target date
- [ ] First "Weekly update" issue opened, and `DECISIONS.md` started with the agreed authors and author order

## Known issues

- [Anything a coauthor or replicator should know]

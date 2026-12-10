# Code conventions

- The scripts already in the three folders are a small worked example in base R; replace them with your own. `run_all.sh` also runs Python (`.py`), Stata (`.do`) and shell (`.sh`) scripts.
- `run_all.sh` at the repo root is the single entry point and runs everything in order: `01_clean/`, then `02_analysis/`, then `03_figures/`.
- Keep inputs and outputs separate: scripts never overwrite raw data, and nothing in `output/` is edited by hand.
- Cleaned data sets have a unique, non-missing key for each row, checked in code.
- Only `01_clean/` reads raw data. Everything after it reads only from `data/clean/` or earlier outputs, and writes only to `data/clean/` or `output/`.
- Use relative paths from the repo root, with no hard-coded paths to personal folders. The one exception is the raw data location, which lives outside the repo.
- **Raw data path:** set it once per machine in a file at the repo root named `paths_local` with your language's extension, for example `paths_local.R` (`raw_dir <- "/path/to/raw"`; copy `paths_local_example.R` to start), `paths_local.do` (`global RAW "/path/to/raw"`) or `paths_local.py` (`RAW_DIR = "/path/to/raw"`). Scripts in `01_clean/` load it first. The `.gitignore` keeps these files out of the repo, so each coauthor writes their own.
- **Where to run:** non-public data is processed only where it lives, usually the project's folder on the university research cluster. Point `paths_local` there on the cluster (and on a laptop, at public data or the optional fake data in `data/sample/`), pull the repo on the cluster and run `run_all.sh`, then commit the aggregate outputs and push. See the handbook's where-code-runs page.
- Write tables in the form the manuscript uses: `.tex` for LaTeX, `.docx` or `.rtf` for Word. For a Word paper, also write each number quoted in the text to `output/tables/in_text_numbers.csv`.
- AI coding tools follow `AGENTS.md` at the repo root. Review every change before committing.
- Set random seeds wherever randomness is involved.
- Start each script with a short header: what it does, its inputs, and its outputs.
- Before a full draft goes to your advisor, run `run_all.sh` from raw data on a clean setup.
- AI coding tools are welcome for review and debugging. Review every change before committing, and never point them at a folder, or run them on a machine, where they can reach identifiable data, unless the tool is approved for that data.
- Any analysis code that AI wrote or substantially changed is first run on simulated data where you know the right answer, and that check stays in the repo (for example in `code/tests/`).
- Use AI on code you could have written and can explain yourself. If you could not check it line by line, write it yourself first.

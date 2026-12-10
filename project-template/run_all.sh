#!/usr/bin/env bash
# Runs the whole pipeline in order: code/01_clean, then 02_analysis, then 03_figures.
# Within each folder, scripts run in alphabetical order, so number them (01_load.R, 02_merge.R).
#
# Usage, from the repo root:   bash run_all.sh
# Run one stage only:          bash run_all.sh 02_analysis
#
# Supported scripts: .R (Rscript), .py (python3), .do (Stata), .sh (bash).
# Stata: set the STATA variable if your command is not stata-mp,
#        for example   STATA=stata-se bash run_all.sh
# A log for each script is written to output/logs/. The run stops at the first error.
#
# Raw data path: each person sets it in paths_local.R / .do / .py at the repo root
# (see code/README.md). On the research cluster it points at the project's folder there.
#
# On a cluster, run this inside one job with a time limit, never on a login node,
# and load software here, recording the versions in README.md, for example:
#   module load R/4.3.2        # or python/3.12, stata/18 (check: module avail)

set -euo pipefail
cd "$(dirname "$0")"

STATA="${STATA:-stata-mp}"
PYTHON="${PYTHON:-python3}"
LOGDIR="output/logs"
mkdir -p "$LOGDIR" data/clean output/tables output/figures

if [ "$#" -gt 0 ]; then
  STAGES=("$@")
else
  STAGES=(01_clean 02_analysis 03_figures)
fi

count=0
start=$(date +%s)

for stage in "${STAGES[@]}"; do
  dir="code/$stage"
  if [ ! -d "$dir" ]; then
    echo "No such folder: $dir" >&2
    exit 1
  fi
  while IFS= read -r script; do
    name="$(basename "$script")"
    log="$LOGDIR/${stage}__${name%.*}.log"
    echo "==> $script"
    case "$script" in
      *.R|*.r) Rscript "$script" >"$log" 2>&1 ;;
      *.py)    "$PYTHON" "$script" >"$log" 2>&1 ;;
      *.do)    "$STATA" -b do "$script" && mv -f "${name%.do}.log" "$log" ;;
      *.sh)    bash "$script" >"$log" 2>&1 ;;
      *)       continue ;;
    esac || { echo "FAILED: $script (see $log)" >&2; exit 1; }
    count=$((count + 1))
  done < <(find "$dir" -maxdepth 1 -type f \( -name '*.R' -o -name '*.r' -o -name '*.py' -o -name '*.do' -o -name '*.sh' \) | LC_ALL=C sort)
done

end=$(date +%s)
echo "Done: $count script(s) in $((end - start)) seconds. Logs are in $LOGDIR/."

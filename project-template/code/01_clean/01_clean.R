# 01_clean.R
# What:    reads the raw data, checks the key, builds the analysis variables
# Inputs:  sample.csv in raw_dir (set in paths_local.R; defaults to data/sample)
# Outputs: data/clean/analysis.csv
# Example script: replace it with your project's own cleaning steps.

raw_dir <- "data/sample"
if (file.exists("paths_local.R")) source("paths_local.R")

raw <- read.csv(file.path(raw_dir, "sample.csv"))

# Every row has a unique, non-missing key.
stopifnot(!anyNA(raw$id), !anyDuplicated(raw$id))

clean <- raw
# Missing stays missing: team_size is NA when it was not reported, and 0 is a real zero.
clean$log_team_size <- log1p(clean$team_size)

dir.create("data/clean", showWarnings = FALSE, recursive = TRUE)
write.csv(clean, "data/clean/analysis.csv", row.names = FALSE)
cat("Rows written:", nrow(clean), "\n")
cat("Missing team_size:", sum(is.na(clean$team_size)), "\n")

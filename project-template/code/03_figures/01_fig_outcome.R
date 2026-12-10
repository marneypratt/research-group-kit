# 01_fig_outcome.R
# What:    plots the outcome by treatment group
# Inputs:  data/clean/analysis.csv
# Outputs: output/figures/fig1_outcome_by_group.png
# Example script: replace it with your project's own figures.

d <- read.csv("data/clean/analysis.csv")

dir.create("output/figures", showWarnings = FALSE, recursive = TRUE)
png("output/figures/fig1_outcome_by_group.png", width = 1600, height = 1200, res = 200)
boxplot(outcome ~ treated, data = d, names = c("Control", "Treated"),
        xlab = "", ylab = "Outcome")
invisible(dev.off())

# 01_main_model.R
# What:    estimates the main model and records the numbers quoted in the text
# Inputs:  data/clean/analysis.csv
# Outputs: output/tables/t1_main_model.csv, output/tables/in_text_numbers.csv
# Example script: replace it with your project's own analysis.

d <- read.csv("data/clean/analysis.csv")

m <- lm(outcome ~ treated + female + factor(cohort), data = d)
est <- summary(m)$coefficients

t1 <- data.frame(
  term      = rownames(est),
  estimate  = round(est[, "Estimate"], 3),
  std_error = round(est[, "Std. Error"], 3),
  p_value   = round(est[, "Pr(>|t|)"], 3),
  row.names = NULL
)

dir.create("output/tables", showWarnings = FALSE, recursive = TRUE)
write.csv(t1, "output/tables/t1_main_model.csv", row.names = FALSE)

# Every number quoted in the text, with the script that produced it.
in_text <- data.frame(
  name   = c("n_obs", "treated_estimate"),
  value  = c(nobs(m), round(coef(m)[["treated"]], 3)),
  source = "code/02_analysis/01_main_model.R"
)
write.csv(in_text, "output/tables/in_text_numbers.csv", row.names = FALSE)
print(t1)

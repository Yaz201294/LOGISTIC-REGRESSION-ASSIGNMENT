# Run the whole analysis from a fresh R session (working directory = project
# root, e.g. open regression-analysis.Rproj in RStudio, then source this file).
scripts <- c("01_generate_data.R", "02_import_clean.R", "03_eda.R",
             "04_assumptions.R", "05_univariable_logistic.R",
             "06_multiple_logistic.R", "07_interactions.R",
             "08_diagnostics.R", "09_tables_figures.R")
for (s in scripts) {
  message("\n==== Running ", s, " ====")
  source(file.path("R", s), echo = FALSE)
}
message("\nAll scripts finished. Render the report with:\n",
        "  quarto render reports/regression_analysis.qmd")

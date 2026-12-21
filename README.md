# Knowledge and Attitude of Healthcare Providers Towards Adolescents with Intellectual Disability in Outpatient Clinics, Hospital Pakar Universiti Sains Malaysia (HPUSM)

**Course:** GDT500 Analisa Pelbagai Variabel (Multivariable Analysis). **Lecturer:** Prof Kim

A reproducible logistic regression analysis in R and Quarto, following the **RREAAAPP** framework (Reason, Read, Explore, Assume, Apply, Assess, Present, Publish).

## 1. Assignment objectives

Knowledge and attitude are analysed as **two separate binary outcomes**, with knowledge included as one of the factors that may influence attitude.

1. Describe the respondents and their knowledge and attitude levels.
2. Estimate crude associations with good knowledge and with good attitude (univariable logistic regression).
3. Estimate adjusted associations for each outcome (multiple logistic regression with a priori predictors).
4. Test pre-specified interactions: for knowledge, profession x department and adolescence course x treated OKU patients; for attitude, knowledge x treated OKU patients.
5. Check logistic regression assumptions, influential observations (Cook's distance, DFBETAS, leverage), fit, discrimination and calibration, and compare models, for both outcomes.
6. Present everything in a reproducible Quarto report and publish it.

## 2. Group members

| No. | Name | Matric number |
|---:|---|---|
| 1 | Dr Yazreen Najihah Binti Mohamed @ Mohd Nor | 24203206 |
| 2 | Dr Aidil Hasibuan bin Abd Rahman | 24203204 |
| 3 | Dr Amalina binti Anuar | 24203205 |
| 4 | Dr Madiihah binti Mohamad Nasriff | 24203199 |

## 3. Dataset

| Item | Description |
|---|---|
| File | `data/raw/FINALIZED DATA KA IDA.sav` (SPSS), with a CSV copy `data/raw/knowledge_raw.csv` |
| Type | **Real survey data** (not simulated), cross-sectional survey of healthcare providers in HPUSM outpatient clinics |
| Rows | 1,002 in the file; 258 respondents after removing 744 blank rows |
| Outcome 1 | `KNOWLEDGE`: good (1, n = 196, 76.0%) vs poor (0, n = 62) |
| Outcome 2 | `ATTITUDE`: good (1, n = 229, 88.8%) vs poor (0, n = 29); knowledge is a predictor |
| Predictors | Age, years of service, gender, marital status, education, profession, department, adolescence course, OKU course, treated OKU patients, OKU family member |
| Missing data | None after removing blank rows |

See `docs/data_dictionary.md` for coding and reference categories, and `docs/data_generation.md` for cleaning decisions.

> **Data sharing.** Check that your ethics approval or data owner allows the raw data to be published before making this repository public. If not, delete `data/raw/` and `data/processed/` from the public copy (or add them to `.gitignore`) and state how the data can be requested.

## 4. Software requirements

- R 4.4 or later (developed with R 4.4.3)
- Quarto 1.4 or later (developed with Quarto 1.6.43)
- RStudio (recommended) or any editor

## 5. R packages

tidyverse, haven, janitor, skimr, naniar, gtsummary, gt, broom, broom.helpers, cardx, car, performance, parameters, ggeffects, marginaleffects, pROC, rms, brglm2 (Firth regression), splines (base R), patchwork, scales, ggrepel, detectseparation, knitr, rmarkdown, renv.

Exact versions are recorded in `renv.lock`.

## 6. Repository structure

```
regression-analysis-assignment/
|-- README.md
|-- .gitignore
|-- renv.lock                     # package versions
|-- regression-analysis.Rproj
|-- run_all.R                     # runs scripts 01-09 in order
|-- data/
|   |-- raw/                      # original .sav, CSV copy, checksum (never edited)
|   |-- processed/                # knowledge_clean.csv / .rds
|-- R/
|   |-- 00_setup.R                # packages, paths, theme, helpers, model formulas
|   |-- 01_generate_data.R        # preserves the real data (no simulation)
|   |-- 02_import_clean.R         # READ
|   |-- 03_eda.R                  # EXPLORE
|   |-- 04_assumptions.R          # ASSUME
|   |-- 05_univariable_logistic.R # APPLY (univariable)
|   |-- 06_multiple_logistic.R    # APPLY (multiple)
|   |-- 07_interactions.R         # APPLY (interactions)
|   |-- 08_diagnostics.R          # ASSESS
|   |-- 09_tables_figures.R       # PRESENT
|-- reports/
|   |-- regression_analysis.qmd   # Quarto source
|   |-- regression_analysis.html  # rendered, self-contained report
|-- outputs/
|   |-- tables/                   # CSV and HTML tables (Tables 1-5 and supporting)
|   |-- figures/                  # PNG figures (300 dpi)
|   |-- models/                   # saved model objects (.rds)
|-- docs/
|   |-- data_dictionary.md
|   |-- data_generation.md
|   |-- analysis_plan.md
|   |-- spss_codebook.csv
|-- references/
    |-- references.bib
```

## 7. How to reproduce

1. Open `regression-analysis.Rproj` in RStudio (this sets the working directory to the project root).
2. Restore the package versions:
   ```r
   install.packages("renv")
   renv::restore()
   ```
3. Run the analysis:
   ```r
   source("run_all.R")
   ```
   This writes all tables to `outputs/tables/`, all figures to `outputs/figures/` and the cleaned data to `data/processed/`.
4. Render the report (step 3 is optional, because the report runs the same scripts):
   ```bash
   quarto render reports/regression_analysis.qmd
   ```

All paths are relative to the project root, and the bootstrap validation uses a fixed seed (`20261221`), so the results are identical on every run.

## 8. Data generation

No data were generated. `R/01_generate_data.R` only preserves the supplied dataset: it records a checksum, writes a CSV copy and exports the SPSS codebook. Details are in `docs/data_generation.md`.

## 9. Statistical analysis overview

Each script has a Part A (outcome 1, knowledge) and a Part B (outcome 2, attitude).

- **Univariable models:** crude ORs with profile-likelihood 95% CIs (Table 3; attitude Table A2).
- **Multiple model, knowledge:** age, gender, marital status, profession, department, adolescence course, OKU course, treated OKU patients, OKU family member, chosen a priori (Table 4).
- **Multiple model, attitude:** knowledge, age, gender, profession, treated OKU patients, OKU family member (kept small because there are only 29 poor-attitude respondents), with Firth penalised regression as a sensitivity analysis (Table A3).
- **Interactions:** profession x department; adolescence course x treated OKU; likelihood-ratio tests against the main model on identical observations; predicted-probability plots.
- **Assumptions:** linearity in the logit (splines, Box-Tidwell), independence, VIF/GVIF, events per variable, separation, convergence.
- **Diagnostics:** Cook's distance, DFBETAS, leverage, sensitivity refits.
- **Performance:** AIC, McFadden/Nagelkerke/Tjur pseudo-R², Hosmer-Lemeshow, ROC/AUC, calibration plot, Brier score, bootstrap optimism correction (Table 5).

**Main findings (main-effects model, n = 258):** being a doctor (adjusted OR 4.90, 95% CI 2.06 to 12.60), being married (OR 4.61, 1.82 to 12.20) and working in a non-surgical department (OR 2.04, 1.07 to 3.97) were associated with higher odds of good knowledge, and male gender with lower odds (OR 0.28, 0.14 to 0.57). Neither interaction was statistically significant. AUC was 0.757 (0.709 after optimism correction).

**Main findings (attitude model, n = 258):** good knowledge (adjusted OR 2.77, 95% CI 1.16 to 6.63) and being a doctor (OR 5.60, 1.62 to 26.20) were independently associated with a good attitude, and both findings held with Firth correction and in leave-one-out refits. The knowledge x treated OKU interaction was not significant. AUC was 0.791 (0.761 after optimism correction).

The report gives the full interpretation and limitations.

## 10. Rendering the Quarto report

```bash
quarto render reports/regression_analysis.qmd
```

The output `reports/regression_analysis.html` is self-contained (`embed-resources: true`) and can be submitted or emailed as a single file.

## 11. GitHub repository

[GitHub repository link to be added]

## 12. Posit Connect report

[Posit Connect link to be added]

### Publishing steps

1. In RStudio, go to **Tools > Global Options > Publishing** and connect your Posit Connect server (or Posit Connect Cloud) account.
2. Open `reports/regression_analysis.qmd` and click **Publish** (the blue icon). Choose **Publish document with source code** so Connect can re-render it, or **Publish rendered document only** to upload the HTML.

   From the command line, the same can be done with:
   ```bash
   quarto publish connect reports/regression_analysis.qmd --server https://<your-connect-server>
   ```

   To deploy with the R package `rsconnect` instead:
   ```r
   rsconnect::deployDoc("reports/regression_analysis.qmd")
   ```
3. When deploying with source code, Connect installs the packages listed in `renv.lock`, and the deployment needs the `data/`, `R/` and `references/` folders. Deploying the rendered HTML avoids this.
4. In the Connect dashboard, set **Access** to the visibility your lecturer requires (for example, "Anyone, no login required").
5. Open the published URL, check that the tables, figures, table of contents and folded code work, and record the URL in section 12 above and in the report title page.

## 13. References

Full list in `references/references.bib`. Key sources:

- Hosmer DW, Lemeshow S, Sturdivant RX. *Applied Logistic Regression*. 3rd ed. Wiley; 2013.
- Harrell FE. *Regression Modeling Strategies*. 2nd ed. Springer; 2015.
- Steyerberg EW. *Clinical Prediction Models*. 2nd ed. Springer; 2019.
- Peduzzi P, et al. A simulation study of the number of events per variable in logistic regression analysis. *J Clin Epidemiol*. 1996;49:1373-1379.
- Cook RD. Detection of influential observation in linear regression. *Technometrics*. 1977;19:15-18.
- Belsley DA, Kuh E, Welsch RE. *Regression Diagnostics*. Wiley; 1980.
- R Core Team. *R: A Language and Environment for Statistical Computing*. R Foundation; 2024.

# Code for: The importance of social interactions and trust in organizations for landowner interest in temporary versus permanent conservation programs

This repository contains the code to reproduce the primary analyses and results reported in the manuscript.

The analyses use landowners' answers to a 2023 survey about big game and conservation programs on private land in the northern Intermountain West, USA. We mailed the survey to 4,114 owners of properties of 40 acres or more, and 1,011 responded. The survey data (`data_survey.csv`) have one row for each of the 991 respondents who answered at least one of the questions used in our analyses: interest in a habitat lease, likelihood of placing a conservation easement on their land, interactions with and trust in agencies and organizations, year born, political views, and the percent of household income from non-agricultural sources. The full questionnaire is in Appendix S1 of the manuscript's supplement. The survey data are archived separately on Zenodo (see [Data](#data)).

## Data

Download `data_survey.csv` from the Zenodo data record ([https://doi.org/10.5281/zenodo.24944959](https://doi.org/10.5281/zenodo.24944959)) and save it in the `data` folder (see `data/README.md`). The data record will be public when the manuscript is published.

To protect landowners' privacy, each landowner's state and county are replaced with a single random two-letter code (`state_county`).

## Reproducing the analyses

1. Open the `.Rproj` file in RStudio, so that all file paths work from the project folder.
2. Install the R packages. This project uses [`renv`](https://rstudio.github.io/renv/) to record the package versions we used (R 4.4.1). When you open the `.Rproj` file, `renv` installs itself; then run `renv::restore()` to install the packages.
3. Render the scripts in the order of the folders and file names below (e.g., in RStudio, open each `.qmd` file and click **Render**). Each script reads the outputs of the scripts before it.

*Multinomial regression results will differ slightly from the manuscript.* The masked `state_county` codes put the state and county group-level effect in the multinomial logistic regression model in a different order than in our original analysis, which changes the sampler's random draws. Some posterior means, credible intervals, and predicted probabilities therefore differ from those reported in the manuscript in the second decimal place. These differences don't change which coefficients are supported (probability of direction \> 0.90).

**A C++ compiler must be installed in order to fit the multinomial logistic regression model.** The model is fit with `brms`, which is based on Stan and so requires a C++ compiler. See the "How do I install brms?" section of the [`brms` website](https://paulbuerkner.com/brms/) and the [RStan installation guide](https://github.com/stan-dev/rstan/wiki/RStan-Getting-Started) for instructions for your operating system.

## Description of the repository structure

* **data**
  + `README.md`. Where to download the survey data (`data_survey.csv`). The processing scripts also save the formatted survey data (`data_survey_formatted.csv`) and the data for the model (`data_for_model.rda`) in this folder.
* **metadata**
  + `covariate_info.csv`. The covariates in the model: column names, readable names, and type (continuous, categorical, or binary).
* **scripts**. Run the scripts in the order of the folders and file names below.
  + `00_setup.R`. File paths, file names, and the interest group color palette. Every script sources this file.
  + **00_processing**
    - `01_data_format.qmd`. Code to calculate age and income from agriculture, group survey answers, and create the counts for Table 1.
    - `02_factor_analysis_trust_interactions.qmd`. Code for the factor analyses of trust in (Q20) and interactions with (Q19) agencies and organizations (Appendix S3).
    - `03_data_create_model_variables.qmd`. Code to create the trust and USDA interaction covariates and the interest groups (the response variable), and to check the covariates for correlations and multicollinearity.
    - `utils_calculate_and_plot_cramersV.R`. Function to calculate and plot Cramér's V for categorical covariates.
  + **01_analysis**
    - `01_famd.qmd`. Code for the factor analysis of mixed data (FAMD).
    - `02_fit_multinomial_model.qmd`. Code to fit the multinomial logistic regression model in the Bayesian framework, check convergence and run posterior predictive checks (Appendix S6), and summarize the coefficients (Appendix S7).
    - `03_generate_predictions.qmd`. Code to predict the probability of each interest group across each covariate (population level).
  + **02_figures**
    - `fig01.qmd`. Code to create Figure 1 (FAMD).
    - `fig02.qmd`. Code to create Figure 2 (odds ratios from the multinomial logistic regression model).
    - `fig03-05.qmd`. Code to create Figures 3–5 (predicted probabilities across income from agriculture and a positive interaction with USDA, trust in conservation nonprofits / land trusts, and political orientation).
* **output**. Outputs of the scripts, by analysis.
  + **tables**. Counts for Table 1 and the full cross-tab of survey answers.
  + **factor_analysis**. Results of the trust factor analysis.
  + **famd**. FAMD results.
  + **multinomial_regression**. The fitted model, trace plots, posterior predictive checks, coefficients, odds ratios, and predicted probabilities.
  + **figures**. Figures 1–5.

## Code/software

All scripts were run using R version 4.4.1 (R Core Team 2024). The packages each script uses are loaded at the top of the script and cited below.

- Auguie, B. 2017. _gridExtra: Miscellaneous Functions for "Grid" Graphics_. R package version 2.3, <https://CRAN.R-project.org/package=gridExtra>.
- Bernaards, C.A., and R.I. Jennrich. 2005. Gradient projection algorithms and software for arbitrary rotation criteria in factor analysis. *Educational and Psychological Measurement* 65: 676-696. <https://doi.org/10.1177/0013164404272507>.
- Bürkner, P.-C. 2017. brms: An R package for Bayesian multilevel models using Stan. *Journal of Statistical Software* 80(1): 1-28. <https://doi.org/10.18637/jss.v080.i01>.
- Bürkner, P.-C., J. Gabry, M. Kay, and A. Vehtari. 2025. _posterior: Tools for Working with Posterior Distributions_. R package version 1.6.1, <https://CRAN.R-project.org/package=posterior>.
- Comtois, D. 2025. _summarytools: Tools to Quickly and Neatly Summarize Data_. R package version 1.1.4, <https://CRAN.R-project.org/package=summarytools>.
- Firke, S. 2024. _janitor: Simple Tools for Examining and Cleaning Dirty Data_. R package version 2.2.1, <https://CRAN.R-project.org/package=janitor>.
- Fox, J., and S. Weisberg. 2019. *An R Companion to Applied Regression*. Third edition. Sage, Thousand Oaks, CA. <https://www.john-fox.ca/Companion/>.
- Gabry, J., D. Simpson, A. Vehtari, M. Betancourt, and A. Gelman. 2019. Visualization in Bayesian workflow. *Journal of the Royal Statistical Society Series A* 182: 389-402. <https://doi.org/10.1111/rssa.12378>.
- Kassambara, A., and F. Mundt. 2020. _factoextra: Extract and Visualize the Results of Multivariate Data Analyses_. R package version 1.0.7, <https://CRAN.R-project.org/package=factoextra>.
- Kay, M. 2024. _tidybayes: Tidy Data and Geoms for Bayesian Models_. R package version 3.0.7, <https://doi.org/10.5281/zenodo.1308151>.
- Lê, S., J. Josse, and F. Husson. 2008. FactoMineR: A package for multivariate analysis. *Journal of Statistical Software* 25(1): 1-18. <https://doi.org/10.18637/jss.v025.i01>.
- Lüdecke, D., M.S. Ben-Shachar, I. Patil, and D. Makowski. 2020. Extracting, computing and exploring the parameters of statistical models using R. *Journal of Open Source Software* 5(53): 2445. <https://doi.org/10.21105/joss.02445>.
- Makowski, D., M.S. Ben-Shachar, and D. Lüdecke. 2019. bayestestR: Describing effects and their uncertainty, existence and significance within the Bayesian framework. *Journal of Open Source Software* 4(40): 1541. <https://doi.org/10.21105/joss.01541>.
- Meyer, D., A. Zeileis, K. Hornik, and M. Friendly. 2024. _vcd: Visualizing Categorical Data_. R package version 1.4-13, <https://CRAN.R-project.org/package=vcd>.
- Müller, K. 2025. _here: A Simpler Way to Find Your Files_. R package version 1.0.2, <https://CRAN.R-project.org/package=here>.
- R Core Team. 2024. R: A Language and Environment for Statistical Computing. R Foundation for Statistical Computing, Vienna, Austria. <https://www.R-project.org/>.
- Revelle, W. 2025. _psych: Procedures for Psychological, Psychometric, and Personality Research_. Northwestern University, Evanston, Illinois. R package version 2.5.6, <https://CRAN.R-project.org/package=psych>.
- Rinker, T.W., and D. Kurkiewicz. 2018. _pacman: Package Management for R_. R package version 0.5.1, <https://CRAN.R-project.org/package=pacman>.
- Rizopoulos, D. 2006. ltm: An R package for latent variable modelling and item response theory analyses. *Journal of Statistical Software* 17(5): 1-25. <https://doi.org/10.18637/jss.v017.i05>.
- Stan Development Team. 2025. _RStan: The R Interface to Stan_. R package version 2.32.7, <https://mc-stan.org/>.
- Ushey, K., and H. Wickham. 2025. _renv: Project Environments_. R package version 1.1.5, <https://CRAN.R-project.org/package=renv>.
- Wickham, H. et al. 2019. Welcome to the tidyverse. *Journal of Open Source Software* 4(43): 1686. <https://doi.org/10.21105/joss.01686>.
- Wilke, C.O. 2025. _cowplot: Streamlined Plot Theme and Plot Annotations for 'ggplot2'_. R package version 1.2.0, <https://CRAN.R-project.org/package=cowplot>.
- Zhu, H. 2024. _kableExtra: Construct Complex Table with 'kable' and Pipe Syntax_. R package version 1.4.0, <https://CRAN.R-project.org/package=kableExtra>.

## Citation

If you use this code, please cite the version archived on Zenodo, using the DOI and citation on its Zenodo record.

## License

The code is licensed under the MIT License (see `LICENSE`).

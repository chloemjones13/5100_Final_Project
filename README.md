# Political Polarization and Economic Uncertainty in the U.S. (1980–2026)

**Georgetown University | DSAN 5100 Final Project**

## Project Overview

This project examines how political polarization has changed in the United States and whether congressional polarization and economic uncertainty move together over time. Political polarization can affect Congress's ability to pass budgets and resolve debt-ceiling disputes, making its relationship with economic uncertainty relevant to policymakers, investors, and the public.

We examine polarization at two levels: ideological extremity and party-line voting in Congress, and presidential voting margins across U.S. counties. We use statistical hypothesis testing to investigate changes in polarization and time-series analysis to examine its relationship with economic uncertainty.

## Research Questions

1. Has political polarization in the U.S. Congress increased since 1980?
2. Has geographic polarization across U.S. counties increased between 2000 and 2024, and how does it differ across urban and rural counties and Census regions?
3. Do congressional polarization and economic uncertainty move together over time, and does past polarization improve predictions of economic uncertainty?

## Data Sources

| Source | Data | Time period |
|---|---|---|
| [Voteview](https://voteview.com/) | Congressional DW-NOMINATE ideology scores, roll-call records, and member votes | 1980–2026 |
| [MIT Election Data and Science Lab](https://electionlab.mit.edu/) | County-level presidential election results | 2000 and 2024 |
| [U.S. Census Bureau](https://www.census.gov/) | County population density, income, and education from the Decennial Census and ACS | 2000 and 2020–2024 |
| [USDA Economic Research Service](https://www.ers.usda.gov/) | Rural-Urban Continuum Codes | County classification |
| [Federal Reserve Economic Data (FRED)](https://fred.stlouisfed.org/) | Economic Policy Uncertainty (EPU), VIX, 10-year Treasury yield, and recession indicator | Joint time-series window: 1990–2026 |
| [Yahoo Finance](https://finance.yahoo.com/) | S&P 500 data | Joint time-series window: 1990–2026 |
| Manually compiled political event records | Government shutdowns and debt-ceiling standoffs | Selected events |

County-level datasets are matched using FIPS codes. Unmatched counties are excluded. The time-series analysis uses calendar quarters to align congressional voting and economic data and reduce the impact of low monthly congressional voting activity.

## Statistical Analysis

### Congressional Polarization

- Compare absolute DW-NOMINATE scores between members of the 97th and 118th Congresses using a Welch two-sample t-test, with a permutation test as a robustness check.
- Examine changes in party-line voting over time and compare patterns in the House and Senate.

### Geographic Polarization

- Use a paired t-test to compare absolute presidential vote margins in the same counties in 2000 and 2024.
- Use a chi-square test of independence to evaluate the relationship between rural-urban classification and landslide status (an absolute margin of at least 20 percentage points) in 2024.
- Compare county vote margins across Census regions using ANOVA, with alternative tests as appropriate for the assumptions.
- Use bootstrapping to estimate a 95% confidence interval for the median within-county change in absolute vote margin from 2000 to 2024.

### Time-Series Analysis

The time-series component examines quarterly party-line vote share as a measure of congressional polarization, alongside quarterly EPU and VIX as measures of economic uncertainty. The planned workflow includes:

- Classical decomposition, lag plots, ACF and PACF.
- ADF and KPSS stationarity tests and differencing where appropriate.
- ARIMA model selection using AIC and BIC, automatic model selection, and residual diagnostics.
- Forecast evaluation against benchmark models using MAE and MSE.
- A final forecast of quarterly party-line voting and interactive Plotly visualization.
- Structural-break analysis to investigate a possible shift around 1994.
- Cross-correlation and Granger tests to examine whether past polarization helps predict economic uncertainty.

Government shutdowns, debt-ceiling standoffs, government control, and recessions provide additional economic and political context. Granger test results indicate predictive relationships, not necessarily causal effects.

## Repository Structure

- [`notebooks/`](notebooks/) — Data processing and statistical analysis notebooks.
- [`DSAN_5100_Final_Project_Proposal.docx`](DSAN_5100_Final_Project_Proposal.docx) — Research questions, data sources, planned methodology, and team responsibilities.
- [Project presentation](Has%20U.S.%20political%20polarization%20increased%20since%201980%20in%20Congress%20and%20across%20U.S.%20counties%2C%20and%20does%20it%20move%20together%20with%20economic%20uncertainty%20over%20time.pptx) — Overview of the research design and statistical methods.
- `README.md` — Project documentation.

## Getting Started

```bash
git clone https://github.com/chloemjones13/5100_Final_Project.git
cd 5100_Final_Project
```

Open the notebooks in `notebooks/` and follow their data-loading and analysis instructions. Refer to the proposal for additional methodological context.


### Install dependencies
 
The notebooks are Quarto (`.qmd`) files with R code. You'll need [R](https://cran.r-project.org/) and [Quarto](https://quarto.org/docs/get-started/) installed. Then install the R packages listed in [`requirements.txt`](requirements.txt) from the project root:
 
```bash
Rscript -e 'install.packages(readLines("requirements.txt", warn = FALSE) |> trimws() |> grep(pattern = "^[^#]", value = TRUE))'
```

## AI Usage Disclosure

Generative AI tools, including ChatGPT, were used to assist with writing and debugging code, reviewing statistical methods and assumptions, improving code readability, and drafting documentation. All AI-generated code and suggestions were reviewed by the team. The team is responsible for the final implementation, statistical interpretations, and conclusions.

## Authors

- **Laura Carbaugh** — Geographic polarization
- **Chloe Jones** — Time-series analysis
- **Anna Kowalchyk** — County patterns and economic context
- **Olivia Semien** — Congressional polarization

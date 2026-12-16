# Philadelphia 311 Service Requests Analysis (2025)

A multi-language data analysis and visualization portfolio project exploring 2025 Philadelphia 311 service request trends using **Python**, **SQL**, and **R**.

## Project Overview

This project examines patterns and monthly dynamics in Philadelphia 311 service requests across 2025 (`data/philly_311_clean.csv`). The workflow is structured across data cleaning, SQL-based querying/aggregation, and data visualization exported to `visuals/`.

## Repository Structure

```text
philly-311-analysis/
├── data/
│   └── philly_311_clean.csv
├── notebooks/
│   ├── 01_cleaning.ipynb
│   ├── 02_sql_analysis.ipynb
│   ├── 03_visualization.ipynb
│   └── 03_visualization.R
├── visuals/
│   └── monthly_trend.png
├── draft.md
└── README.md
Workflow & Notebooks
notebooks/01_cleaning.ipynb: Data inspection, date/time parsing, column standardization, and cleaning into data/philly_311_clean.csv.

notebooks/02_sql_analysis.ipynb: SQL queries and aggregations exploring request counts, categories, and temporal patterns.

notebooks/03_visualization.ipynb: Primary plotting workflow in Python (pandas and matplotlib) generating chart assets in visuals/ (such as visuals/monthly_trend.png).

notebooks/03_visualization.R: Parallel ggplot2 visualization script designed for environments where R shared libraries load without restriction.

Environment & Engineering Notes
R Local Execution Constraint: On this Windows workstation, local Application Control policies block loading shared library .dll files from user library directories when initializing R packages such as tidyverse/magrittr.

Practical Pivot: Rather than letting a local OS policy stall deliverables, chart generation was executed in Python (pandas + matplotlib) to produce reproducible visuals in visuals/, while keeping 03_visualization.R in the repository for reference or execution in an unrestricted R environment (such as Posit Cloud).

VS Code Kernel & Package Paths: When multiple Python paths/environments exist on Windows, always confirm the active notebook kernel (sys.executable) matches the environment where pandas and matplotlib are installed, and restart the kernel after installing packages.

Key Visuals
Monthly Request Trend (visuals/monthly_trend.png): Tracks monthly volume fluctuations across Philadelphia 311 service requests in 2025.

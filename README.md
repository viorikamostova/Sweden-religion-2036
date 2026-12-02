# Forecasting Religious Trends in Sweden (2036)

This repository explores long-term religious change in Sweden (`SWE`) across three dimensions—**Believing**, **Belonging**, and **Practising**—using data from the integrated EVS/WVS dataset (`Trends_VS_1981_2022_Rds_v4_1.rds`, waves 1996, 2006, and 2011) and linear trend projections to **2036**.

## Key Findings
| Dimension | Indicator | 1996 | 2006 | 2011 | 2011 Back-test | 2036 Forecast |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **Believing** | God is important (`F063`: 6–10) | 26.0% | 29.9% | 27.1% | 31.8% | **31.4%** |
| **Belonging** | Religious affiliation (`F025`: >0) | 92.2% | 75.0% | 65.2% | 66.4% | **20.8%** |
| **Practising** | Monthly+ attendance (`F028`: 1–3) | 10.7% | 7.7% | 8.8% | 6.2% | **4.3%** |

## Repository Structure
- `my_forecast.md` — Initial intuitive forecast written prior to data analysis.
- `sweden_religion_2036.R` — R script for data cleaning, percentage calculations, back-testing, linear forecasting, and plotting.
- `sweden_religion_summary.csv` — Summary table of observed, back-tested, and projected values.
- `believing_forecast.png`, `belonging_forecast.png`, `practising_forecast.png` — Linear trend forecast plots to 2036.
- `scenario.md` — Data-driven 2036 scenario and interpretation for Sweden.
- `AI_log.md` — Step-by-step log of how AI was used during the workflow.

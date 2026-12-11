# Data Sources and Access Instructions

## Overview

This project combines multiple data sources to investigate the animated feature film industry between 2001 and 2025.

The original datasets are not included in the GitHub repository due to file size limitations and third-party data licensing conditions.

To reproduce the data preparation and analysis, download the required datasets from their original sources and place them in the `data/raw/` directory using the filenames specified below.

## 1. TMDB — Movie Metadata

Contains movie metadata, production budgets, worldwide revenues, production companies and other film attributes.

Source: [TMDB Movies Dataset — Asaniczka, Kaggle](https://www.kaggle.com/datasets/asaniczka/tmdb-movies-dataset-2023-930k-movies).

The project uses version 11 of this dataset.

Required filename:

- `TMDB_movie_dataset_v11.csv`

The original dataset version should be used wherever possible to ensure consistency with the project results.

Notebook 06 also uses `TMDB_movie_dataset_updated.csv` for a diagnostic comparison with a later download. This file did not contribute records to the final population; it is needed only to reproduce that diagnostic comparison.

## 2. IMDb — Film Metadata and Audience Ratings

Source: [IMDb Non-Commercial Datasets](https://developer.imdb.com/non-commercial-datasets/)

Download:

- [Title Basics](https://datasets.imdbws.com/title.basics.tsv.gz)
- [Title Ratings](https://datasets.imdbws.com/title.ratings.tsv.gz)

Extract the compressed files and save them as:

- `title.basics.tsv`
- `title.ratings.tsv`

IMDb datasets are updated regularly. Newly downloaded versions may therefore produce different results from the snapshots used in this project.

IMDb data is subject to its original terms of use.

## 3. Academy Awards

Source: [The Oscar Award, 1927–2026 — Unanimad, Kaggle](https://www.kaggle.com/datasets/unanimad/the-oscar-award)

Download the dataset and extract both CSV files into the `data/raw/` directory.

Required filenames:

- `full_data.csv`
- `the_oscar_award.csv`

Both files are used during the initial comparison in Notebook 03. The more comprehensive `full_data.csv` is selected for subsequent data integration and analysis.

Original source:
[Academy Awards Database](https://awardsdatabase.oscars.org/)

## 4. Netflix — Streaming Engagement

Source: Netflix's official *What We Watched* engagement reports.

Download the full Excel report from each publication and rename it as specified below.

| Reporting period | Original source | Required filename |
|---|---|---|
| January–June 2023 | [Netflix Report](https://about.netflix.com/en/news/what-we-watched-a-netflix-engagement-report) | `netflix_engagement_2023_H1.xlsx` |
| July–December 2023 | [Netflix Report](https://about.netflix.com/en/news/what-we-watched-the-second-half-of-2023) | `netflix_engagement_2023_H2.xlsx` |
| January–June 2024 | [Netflix Report](https://about.netflix.com/en/news/what-we-watched-the-first-half-of-2024) | `netflix_engagement_2024_H1.xlsx` |
| July–December 2024 | [Netflix Report](https://about.netflix.com/en/news/what-we-watched-the-second-half-of-2024) | `netflix_engagement_2024_H2.xlsx` |
| January–June 2025 | [Netflix Report](https://about.netflix.com/en/news/what-we-watched-the-first-half-of-2025) | `netflix_engagement_2025_H1.xlsx` |
| July–December 2025 | [Netflix Report](https://about.netflix.com/en/news/what-we-watched-the-second-half-of-2025) | `netflix_engagement_2025_H2.xlsx` |

Streaming engagement is analysed separately from theatrical financial performance in Notebook 08d. The final presentation includes the 22-film Netflix case study; streaming is not a fourth Tableau dashboard.

## 5. Supplementary Web Scraping

Additional information is collected programmatically from Wikipedia, including:

- Annie Awards nominations and winners.
- BAFTA animated film nominations and winners.
- Annual lists of animated feature films.
- Animation technique classifications.

The collection and transformation processes are documented in the corresponding Python notebooks.

## 6. Financial Data Enrichment

Additional financial information is collected from:

- [The Numbers](https://www.the-numbers.com/)
- [Box Office Mojo](https://www.boxofficemojo.com/)

Individual source references, collection dates and financial corrections are documented in the financial enrichment audit records.

## 7. Data Directory Structure

| Directory | Purpose |
|---|---|
| `raw/` | Original downloaded datasets |
| `clean/` | Cleaned and integrated datasets |
| `relational/` | Structured datasets corresponding to the MySQL database tables |
| `audit/` | Data quality corrections, enrichment records and original data backups |
| `tableau/` | Analysis-ready datasets prepared for Tableau |

## 8. Final Analytical Outputs

The completed project (presented on 11 December 2026) contains six relational
CSV tables, with 48,145 records in total, and seven analytical exports.

| Relational file | Rows |
|---|---:|
| `films.csv` | 9,292 |
| `studios.csv` | 4,029 |
| `genres.csv` | 23 |
| `film_studios.csv` | 10,799 |
| `film_genres.csv` | 23,574 |
| `nominations.csv` | 428 |

| Analytical export (`tableau/`) | Rows | Grain |
|---|---:|---|
| `film_analysis.csv` | 9,292 | Film |
| `studio_analysis.csv` | 10,799 | Studio–film |
| `genre_analysis.csv` | 23,574 | Genre–film |
| `studio_benchmarks.csv` | 14 | Studio |
| `award_records.csv` | 428 | Nomination |
| `streaming_engagement.csv` | 109 | Film–period |
| `streaming_summary.csv` | 22 | Film |

These are analytical outputs, not additional raw downloads. The streaming
exports support the Python case study and presentation, even though they are
stored alongside Tableau-ready datasets. The published workbook contains
three dashboards: Market & Investment, Studios & Genres, and Creative & Artistic.

[View the Tableau Public workbook](https://public.tableau.com/app/profile/telma.guerreiro/viz/Book1_17969122819400/VisualStyle).
See the [main project README](../README.md) for the methodology, findings,
limitations and final presentation details.

## 9. Reproducibility and Limitations

The project uses historical data snapshots collected during the development of the analysis.

As some sources are updated regularly, downloading newer datasets may result in differences in film counts, audience ratings, financial information and data coverage.

For a complete rebuild, follow the notebook order and MySQL setup in the
main README. Notebooks 08b and 08c depend on the audit snapshots in
`audit/pre_review/` and `audit/pre_enrichment/`, respectively. Verify manual
film-ID mappings before applying corrections or visual style classifications
to regenerated datasets. The full pipeline has not been independently rerun
from scratch for this documentation update.

Only 428 films (4.61%) have both budget and revenue; missing financial values
are not zero. Technique and visual style coverage are also incomplete. The
Netflix sample is purposive and observation periods differ.

All datasets, derived files, audit backups, published dashboards and packaged
workbooks remain subject to their original providers' licensing and usage
conditions. Educational use does not automatically grant redistribution rights.

This project was developed for educational and non-commercial analytical purposes.
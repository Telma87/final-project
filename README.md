# Beyond Disney: 25 Years of Animated Cinema

*Using historical industry trends to inform the future of animated film production.*

**Interactive dashboards:** [Explore Beyond Disney on Tableau Public](https://public.tableau.com/app/profile/telma.guerreiro/viz/Book1_17969122819400/VisualStyle)

**Project status:** Completed and presented on 11 December 2026 (Ironhack Data Analytics, Track B — Business Analytics).

**Final presentation:** [PowerPoint](slides/Beyond-Disney-final-project.pptx) · [PDF](slides/Beyond-Disney-final-project.pdf) · [Slideshow](slides/Beyond-Disney-presentation-mode.ppsx).

## Business Context

The animation industry has undergone significant technological,
artistic and commercial changes over the past 25 years.

Historically dominated by a small number of major studios,
the industry has evolved into a more diverse competitive
landscape, with different production approaches, animation
techniques and artistic styles.

Commercial success and artistic recognition represent two
important but potentially different dimensions of success
within the animation industry.

## Business Problem

A film production company is considering investing in the
development of a new animated feature film, with an estimated
production timeline of four to five years and an expected
release in 2030–2031.

Given the long development cycle and financial commitment
associated with animated feature films, the company needs
to make informed investment and creative decisions that
consider not only current market performance but also the
historical evolution of the animation industry.

The company aims to identify production strategies that
offer promising prospects for both commercial success
and artistic recognition.

## Target Stakeholder

A film production company planning to invest in a new
animated feature film.

## Main Business Question

Considering the evolution of the animation industry between
2001 and 2025, what investment and production strategies
could offer a film production company the strongest prospects
for both commercial success and artistic recognition for
an animated feature film scheduled for release in 2030–2031?

## Secondary Business Question

How do commercial performance, audience reception and artistic recognition
vary across different animation techniques and visual styles?

## Definition of Success

The project considers commercial success and artistic recognition as its two primary objectives, complemented by audience reception and streaming engagement.

### Commercial Success

- Worldwide box office revenue.
- Revenue relative to production budget.
- Commercial performance compared with similar productions.

### Artistic Recognition

- Academy Award nominations and wins.
- Annie Award nominations and wins.
- BAFTA nominations and wins.
- Recognition across different award categories and organisations.

An award nomination is considered a form of artistic
recognition, regardless of whether it results in a win.

### Audience Reception and Engagement

- IMDb ratings and vote counts (TMDB ratings as supplementary context).
- Netflix viewing hours and reported views, analysed separately from theatrical revenue.
- Sustained and seasonal catalogue engagement.

## Analytical Objectives

### Market and Competitive Evolution

- Analyse the evolution of the animation industry between
  2001 and 2025.
- Investigate changes in studio competition, production
  volume and commercial performance.
- Identify established, emerging and declining trends.

### Commercial Performance

- Analyse the relationship between production budgets
  and worldwide box office revenue.
- Compare commercial performance across studios, genres
  and production characteristics.
- Evaluate historical revenue-to-budget ratios.

### Artistic Recognition

- Analyse Academy Award, Annie Award and BAFTA nominations
  and wins.
- Compare artistic recognition across studios and award
  organisations.
- Investigate the relationship between commercial
  performance and artistic recognition.
- Identify characteristics associated with award recognition.
- Explore the recognition of independent animated productions.

### Creative and Artistic Evolution

- Investigate the evolution of animation techniques between 2001 and 2025.
- Compare commercial performance, audience reception and artistic recognition
  across animation techniques.
- Explore visual styles through a purposive comparative case study.
- Explore genres and audience reception; source material remains subject
  to data availability.

### Distribution and Streaming

- Compare selected Netflix animated films across six semi-annual reporting periods (2023–2025).
- Explore breakout success, sustained engagement and seasonality.
- Distinguish audience engagement from financial returns.

## Expected Business Value

The project aims to provide evidence-based recommendations
to support long-term investment decisions, budget allocation,
creative direction and competitive positioning for the
development of a new animated feature film.

The completed analysis identifies historical patterns and strategic
opportunities rather than attempting to guarantee or precisely
predict future movie performance.

## Project Scope

- Industry: Film and Entertainment
- Focus: Animated feature films
- Film release period: 2001–2025
- Award ceremonies: Including 2026 ceremonies recognising
  films released in 2025
- Investment decision year: 2026
- Expected film release: 2030–2031
- Project track: Track B - Business Analytics

The final corrected population contains 9,292 films from TMDB and IMDb,
including eligible theatrical, television and direct-to-video productions.
The visual style case study covers 40 selected films released between
2010 and 2024, within the planned 2010–2025 selection window.
The supplementary Netflix case study covers 22 selected films observed during 2023–2025.


## Technologies

- Python
- Pandas
- NumPy
- Requests
- BeautifulSoup
- lxml
- JupyterLab
- MySQL and MySQL Workbench
- DrawDB
- SQLAlchemy and PyMySQL
- python-dotenv
- Tableau
- Git and GitHub
- Conda
- Matplotlib and Seaborn
- openpyxl

Python is the primary analytical tool. Web scraping supplements the source
datasets; MySQL is used for relational storage, integrity and validation,
not to duplicate Python EDA. Tableau communicates findings interactively.

## Data Sources

The project combines movie metadata, financial information,
audience ratings and award nomination records from multiple
sources.

### TMDB

- [TMDB Movies Dataset](https://www.kaggle.com/datasets/asaniczka/tmdb-movies-dataset-2023-930k-movies)

Provides movie titles, release dates, genres, production companies, production countries, budgets, worldwide revenue
and audience ratings.

### Academy Awards

- [The Oscar Award, 1927–2026 — Unanimad, Kaggle](https://www.kaggle.com/datasets/unanimad/the-oscar-award)

The dataset contains two files:

- `the_oscar_award.csv`: simplified historical award records.
- `full_data.csv`: comprehensive award records with additional   nomination details and film identifiers.

Both files were compared during initial data preparation. The more comprehensive `full_data.csv` was selected as the primary analytical source due to its IMDb identifiers and additional nomination details.

The original data originates from the Academy Awards official database:

- [Academy Awards Database](https://awardsdatabase.oscars.org/)

### IMDb

- [IMDb Non-Commercial Datasets](https://developer.imdb.com/non-commercial-datasets/)

The following datasets are used:

- `title.basics.tsv`: title classifications, release years,   runtimes and genres.
- `title.ratings.tsv`: audience ratings and vote counts.

IMDb identifiers are used to connect movie metadata, audience ratings and Academy Award records.

### Annie Awards

Nomination and winner records are collected from Wikipedia using web scraping.

- [Best Animated Feature](https://en.wikipedia.org/wiki/Annie_Award_for_Best_Animated_Feature)
- [Best Animated Feature – Independent](https://en.wikipedia.org/wiki/Annie_Award_for_Best_Animated_Feature_%E2%80%93_Independent)

The Independent Feature category provides additional recognition of independent animated productions.

### BAFTA

- [BAFTA Award for Best Animated Film](https://en.wikipedia.org/wiki/BAFTA_Award_for_Best_Animated_Film)

Nomination and winner records are collected from Wikipedia to provide an additional perspective on artistic recognition from the British film industry.

### Animation Techniques

- [Wikipedia — lists of animated feature films](https://en.wikipedia.org/wiki/Lists_of_animated_feature_films)
- Annual lists for 2001–2025 (e.g. [2025](https://en.wikipedia.org/wiki/List_of_animated_feature_films_of_2025)).

Animation technique labels and supporting production information are collected from annual film tables. Visual styles are separately assigned through manual analytical classification of selected films.

### Netflix Streaming Engagement

Six official [Netflix engagement reports](https://about.netflix.com/en/news/what-we-watched-a-netflix-engagement-report) cover January 2023 to December 2025.
Comprehensive semi-annual reporting began in 2023; earlier weekly rankings are not combined with these reports because their coverage differs.

### Financial Enrichment

Selected missing budgets and revenues are supplemented using The Numbers and Box Office Mojo. Film-specific source URLs and collection dates are recorded in the enrichment log; source estimates have not all been independently verified.

### Data Availability

Raw files are excluded from Git because of size and third-party usage conditions.
See [Data Sources and Access Instructions](data/README.md) for filenames and download instructions. Both Academy Awards CSV files are documented in the source instructions.
The original TMDB version 11 snapshot should be used where available.
All derived files, backups and packaged workbooks remain subject to source redistribution conditions; educational use alone does not grant publication rights.

## Data Preparation

### Initial Data Exploration

The original datasets are inspected to understand their structure, dimensions, data types, available variables and potential relationships.

IMDb identifiers are identified as the primary connection between the movie and Academy Awards datasets.

### TMDB Cleaning

- Loaded the original dataset in chunks to reduce memory usage.
- Selected records classified as Animation.
- Filtered release years to 2001–2025.
- Retained released productions with runtimes greater
  than 40 minutes.
- Removed exact duplicates and unnecessary columns.
- Investigated duplicated IMDb identifiers.
- Replaced zero budgets and revenues with missing values.
- Treated audience ratings without votes as missing.
- Assessed financial data availability across selected studios.
- Exported conflicting IMDb records separately for review.

The preliminary cleaned dataset contains 6,998 records
and 21 columns.

### Academy Awards Cleaning

- Standardised column names and award category formatting.
- Preserved original film titles and nominee names.
- Standardised award eligibility and ceremony years.
- Filtered the datasets to the relevant study period.
- Investigated apparent duplicate nominations.
- Identified distinct song nominations that would otherwise
  have been incorrectly removed as duplicates.
- Standardised winner values as booleans.
- Excluded awards without associated films.
- Filtered selected acting and short film categories.
- Selected the more detailed dataset as the primary source.

The cleaned dataset contains 2,083 award records across
20 categories, covering 916 unique films.

### IMDb Cleaning

- Loaded the IMDb Basics dataset in chunks.
- Retained records associated with existing TMDB identifiers
  and additional animated movies within the study period.
- Standardised column names and data types.
- Retained movies, television movies and direct-to-video
  productions for further validation.
- Excluded unrelated title classifications.
- Exported excluded titles separately for TMDB validation.
- Investigated missing values and runtime anomalies.
- Filtered IMDb Ratings to the retained title identifiers.
- Validated unique identifiers, ratings and vote counts.

The cleaned IMDb Basics dataset contains 8,323 records,
while IMDb Ratings contains 6,115 records.

### Additional Awards Collection

Annie Awards and BAFTA nomination records are collected
from Wikipedia using Requests, BeautifulSoup and Pandas.

The extraction process includes:

- Identifying tables containing nomination records.
- Extracting film titles, award years and available
  production information.
- Identifying winners through HTML formatting.
- Handling differences in table structure and merged cells.
- Comparing extracted nomination counts with source tables.
- Validating winner counts for each award year.
- Combining the three award categories into a single dataset.

The combined dataset contains 259 award records, including
56 winners and 203 non-winning nominations.

### Animation Technique Collection

- Collected annual Wikipedia tables for all 25 study years.
- Removed records without film titles.
- Standardised technique labels into seven known categories plus Unknown.
- Preserved original labels for transparency.
- Retained repeated title/year entries for matching validation.

The cleaned dataset contains 3,258 records and 10 columns.

### Cleaned Dataset Summary

| Dataset | Records | Columns |
| --- | ---: | ---: |
| TMDB | 6,998 | 21 |
| Academy Awards | 2,083 | 13 |
| IMDb Basics | 8,323 | 8 |
| IMDb Ratings | 6,115 | 3 |
| Additional Awards | 259 | 10 |
| Animation Techniques | 3,258 | 10 |

These counts reflect the datasets following preliminary
cleaning and before data integration.

### Additional Awards Coverage

| Organisation | Category | Award years | Records | Wins |
| --- | --- | --- | ---: | ---: |
| Annie Awards | Best Animated Feature | 2001–2025 | 138 | 25 |
| Annie Awards | Best Independent Feature | 2015–2025 | 55 | 11 |
| BAFTA | Best Animated Film | 2006–2025 | 66 | 20 |

Differences in category coverage will be considered when
comparing artistic recognition over time.

## Data Integration

The original TMDB population was validated against IMDb title types,
adult flags, runtimes and identifiers. Duplicate records were ranked
using title agreement, year and runtime differences, votes and completeness.
Missing IMDb identifiers were recovered using unambiguous title/year
matches with runtime differences of no more than 10 minutes.

Recent TMDB records contained outdated release statuses and incomplete
metadata. Testing a newly downloaded version did not resolve this issue.
Rather than introduce an additional API, eligible IMDb-only films were
added across the study period after conservative duplicate screening.

The integrated population contains 6,335 retained TMDB-based records
and 2,991 additional IMDb records. Independent film identifiers are
assigned to support relational integrity.

Academy Award records are linked by IMDb identifier. Annie Awards,
BAFTA and animation technique records are linked by normalised titles
and years, allowing a one-year difference while prioritising exact
year matches. Ambiguous matches are not assigned automatically.

| Integrated measure (before manual review and enrichment) | Records / films |
| --- | ---: |
| Films | 9,326 |
| Matched nominations | 428 |
| Winning nominations | 88 |
| Films with IMDb ratings | 5,835 |
| Films with known animation techniques | 1,727 |
| Films with production company information | 4,909 |
| Films with both budget and revenue | 428 |

All nine previously unmatched recent Oscar animated feature nominees
were recovered through the IMDb expansion.

## Relational Database

The conceptual ERM identifies films, studios, genres and nominations.
Many-to-many relationships are resolved using two junction tables.
The ERD is designed in DrawDB and the schema is implemented in MySQL
Workbench. SQLAlchemy and PyMySQL are used to populate existing tables
without replacing their constraints.

![Entity-Relationship Diagram](figures/erd.png)

| Table | Primary key | Final records |
| --- | --- | ---: |
| films | film_id | 9,292 |
| studios | studio_id | 4,029 |
| genres | genre_id | 23 |
| film_studios | film_id, studio_id | 10,799 |
| film_genres | film_id, genre_id | 23,574 |
| nominations | nomination_id | 428 |
| **Total** | | **48,145** |

Primary keys, composite keys, foreign keys and imported record counts
are validated. External IMDb and TMDB identifiers are unique when
available. The database is named `beyond_disney`.

- film 1:N nominations;
- films N:M studios via film_studios;
- films N:M genres via film_genres

## Visual Style Case Study

Animation technique describes the production method, whereas visual
style describes the predominant visual aesthetic.

A purposive sample of 40 films across different animation approaches
is manually classified. The classifications are subjective analytical
judgements, not official industry categories or independently verified
production classifications.

| Visual style | Films |
| --- | ---: |
| Conventional 3D | 10 |
| Painterly / Illustrative | 9 |
| Handcrafted / Textured | 7 |
| Graphic / Comic Book | 6 |
| Anime | 6 |
| Traditional / Hand-drawn | 2 |
| **Total** | **40** |

All 40 films have IMDb ratings; 28 have both budget and revenue after financial enrichment.
Five have unknown animation technique labels. Visual style is
retained separately from technique, and unclassified films remain null.
The classifications are exported to `data/clean/visual_styles.csv`
and incorporated into `data/relational/films.csv` and MySQL.

## Manual Data Quality Review and Financial Enrichment

Initial EDA identified questionable film identities, episodic compilations,
probable duplicates and implausible financial records. Notebook 08b excludes
34 records: three confirmed ineligible, two probable duplicates and 29
unverified records excluded conservatively. These exclusions are not proof
that all unverified titles are invalid. The film `10+2: The Great Secret`
is retained provisionally (release year discrepancy unresolved), with its
unreliable budget and revenue set to missing. Unused studio records and
associated junction rows are removed. All 428 award records and 40 style
classifications are preserved. MySQL and relational CSVs are synchronised.

Notebook 08c identifies 151 enrichment candidates based on awards, popularity,
visual style and franchise relevance. Fifteen are researched; only missing
values are supplemented. Different source coverage is documented, including
conflicting worldwide revenue figures for Mars Express. Enrichment is targeted,
not exhaustive, and may introduce selection bias.

| Financial coverage | After review | After enrichment |
| --- | ---: | ---: |
| Budget | 700 | 708 |
| Revenue | 790 | 804 |
| Both | 419 | 428 |

Audit records in `data/audit/` include `excluded_films.csv`,
`financial_corrections.csv`, `correction_summary.csv`,
`financial_enrichment_candidates.csv`, `financial_enrichment_log.csv` and
`financial_enrichment_summary.csv`. The `pre_review/` and `pre_enrichment/`
backups preserve intermediate inputs for reproducibility.

## Streaming Engagement Case Study

Notebook 08d combines six Netflix reports into 63,047 cleaned title-period
records (the first report includes television). Exact normalised title matching
and manual disambiguation identify 22 selected films and 109 film-period
observations. Hours viewed are available across all six periods; reported views
and runtimes are unavailable for 2023 H1. Netflix release dates are not treated
as original theatrical release dates. Missing observations are not zero.
The analysis uses a purposive sample, not the full Netflix animation catalogue.
Film-level and period-level outputs remain supplementary CSVs, outside MySQL.

## Exploratory Data Analysis

Notebook 09 uses the corrected and enriched relational CSVs, aggregating awards
before joining to preserve one row per film. Studio and genre associations are
analysed separately. The EDA uses descriptive statistics, distributions,
correlations, group comparisons and a sensitivity analysis. The study is
exploratory and descriptive; it does not use formal inferential hypothesis
testing or predictive modelling.

| Indicator | Available films | Coverage |
| --- | ---: | ---: |
| Production budget | 708 | 7.62% |
| Worldwide revenue | 804 | 8.65% |
| Both financial values | 428 | 4.61% |
| IMDb rating | 5,832 | 62.76% |
| TMDB rating | 4,229 | 45.51% |
| Linked production studio | 4,400 | 47.35% |
| Known animation technique | 1,727 | 18.59% |
| Visual style | 40 | 0.43% |

Seven analytical CSVs are exported to `data/tableau/`:

| Dataset | Rows | Grain |
| --- | ---: | --- |
| film_analysis.csv | 9,292 | Film |
| studio_analysis.csv | 10,799 | Studio–film |
| genre_analysis.csv | 23,574 | Genre–film |
| studio_benchmarks.csv | 14 | Studio |
| award_records.csv | 428 | Nomination |
| streaming_engagement.csv | 109 | Film–period |
| streaming_summary.csv | 22 | Film |

## Data Quality and Limitations

### Financial Data Availability

The preliminary cleaned TMDB dataset contains a substantial proportion of
unreported financial information. The following figures describe that
preliminary dataset, before integration:

- Approximately 89% of records have no reported budget.
- Approximately 88% have no reported revenue.
- 444 records contain both budget and revenue information.
- 772 records contain both revenue and production company
  information.

After review and enrichment, 428 of 9,292 films (4.61%) have both budget and
revenue. IMDb-only additions did not originally provide financial information.
Recent years are particularly affected by outdated TMDB coverage.
Films with missing financial information are retained for non-financial
analysis. Financial comparisons use available records and disclose
sample sizes; they are not representative of the entire industry.
Theatrical revenue also does not capture the full value of streaming
or other distribution models.

Financial data availability varies across studios and may
introduce bias into commercial comparisons.

Revenue-to-budget ratios are used as indicators of commercial
performance and do not represent actual profitability, as
marketing, distribution and other costs are not available.

### Film Classification and Identification

Differences between TMDB and IMDb classifications require
further investigation.

The main issues identified include:

- Missing and duplicated IMDb identifiers.
- Conflicting information across movie records.
- Missing and unusually long runtimes.
- Television productions and compilations classified
  as animated movies.
- Inconsistent production company names.
- Potential feature films excluded due to missing runtimes.

These issues were addressed through operational filters, duplicate
resolution and conservative matching. Some valid films may have been
excluded or remain unmatched. Studio relationships use identifiable
TMDB-based company records; ambiguous Wikipedia company strings are
excluded from the junction table. Studio comparisons therefore have
more limited coverage than the integrated production-company field.

### Artistic Recognition

Award organisations differ in their eligibility criteria,
award categories and historical coverage.

The additional awards dataset contains selected animated
feature categories rather than all categories offered
by each organisation.

An absence of award records does not necessarily indicate
that a film was eligible but unsuccessful.

### Additional Data Availability

Animation techniques, visual styles and source material
are not consistently available in the original datasets.

Known animation techniques cover 1,727 films (18.59% of the final
population). The generic Computer label is grouped under CGI as a working
assumption, not proof of exclusively 3D production. Technique trends
must be interpreted within the classified subset.

Visual styles are available for a purposive sample of 40 films, with
unequal group sizes and incomplete financial information. Comparisons
are exploratory and cannot establish industry-wide style prevalence.
Source material remains subject to data availability.

The analysis identifies historical associations and trends
rather than causal relationships or guaranteed future
commercial outcomes.

### Further Analytical Limitations

- Financial values are nominal USD, not inflation-adjusted; ratios exclude marketing,
  distribution, exhibitor shares and streaming income. Some streaming-first films
  have partial theatrical revenues only. Original estimates may be unreliable.
- Sensitivity filtering (budget at least $100,000 and revenue at least $10,000)
  removes 24 films without changing the budget-category ranking. It does not
  validate individual records or establish definitive eligibility criteria.
- Recorded release counts reflect database coverage as well as industry activity.
  Technique coverage varies by period (16.06–24.02%).
- Studio and genre memberships overlap: portfolio metrics are not exclusive
  studio profits or market shares. Ratings reflect participating users rather
  than verified target audiences. Financial, rating and award samples differ.
- Award eligibility, promotional resources, release reach, budget and franchise
  popularity may confound comparisons. Absence of matched nominations is not
  proof of absence of artistic merit. Award organisations have unequal coverage.
- The visual style sample is subjective and highly selected (36 of 40 films have
  matched nominations). The Anime financial group has only two films and an
  extreme reported ratio of about 125x for Dragon Ball Super: Broly; its median
  is unsuitable as a reliable investment benchmark.
- Netflix alone is not representative of streaming. Unequal availability, release
  timing, catalogue changes and reporting periods affect engagement. Views are
  not unique viewers or financial returns; pre-2023 lifetime viewing is unknown.
  Only five streaming sample films have style classifications.
- Thresholds for genre, studio and technique comparisons are exploratory, not
  statistical guarantees. No causal conclusions or forecasts are made.

## Project Structure

    final-project/
    ├── data/
    │   ├── raw/
    │   ├── clean/
    │   ├── relational/
    │   ├── audit/
    │   │   ├── pre_review/
    │   │   └── pre_enrichment/
    │   ├── tableau/
    │   └── README.md
    ├── notebooks/
    │   └── 10_presentation_visualisations.ipynb
    ├── figures/
    │   └── presentation/
    ├── slides/
    │   ├── ppt_images/
    │   ├── Beyond-Disney-final-project.pdf
    │   ├── Beyond-Disney-final-project.pptx
    │   └── Beyond-Disney-presentation-mode.ppsx
    ├── sql_scripts/
    │   ├── create.sql
    │   └── validate.sql
    ├── tableau/
    │   └── Beyond Disney.twb
    ├── environment.yml
    ├── .gitignore
    └── README.md

### Notebooks

The project contains 14 notebooks: 13 original analytical notebooks and one
post-presentation visualisation notebook.

| Notebook | Purpose |
| --- | --- |
| `01_initial_data_exploration.ipynb` | Initial dataset inspection |
| `02_cleaning_TMDB_dataset.ipynb` | TMDB data cleaning |
| `03_cleaning_Oscars_dataset.ipynb` | Academy Awards data cleaning |
| `04_cleaning_IMDb_dataset.ipynb` | IMDb data cleaning |
| `05_collecting_additional_awards.ipynb` | Annie Awards and BAFTA collection and cleaning |
| `05b_collecting_animation_techniques.ipynb` | Animation technique collection and standardisation |
| `06_data_integration.ipynb` | Dataset integration and final film validation |
| `07_preparing_relational_tables.ipynb` | Relational tables, MySQL import and validation |
| `08_visual_style_classification.ipynb` | Visual style case study and database update |
| `08b_manual_data_quality_review.ipynb` | Manual corrections and audit trail |
| `08c_financial_data_enrichment.ipynb` | Targeted financial research and synchronisation |
| `08d_streaming_engagement.ipynb` | Supplementary Netflix case study |
| `09_exploratory_data_analysis.ipynb` | Completed EDA and Tableau exports |
| `10_presentation_visualisations.ipynb` | Presentation-optimised visualisations with improved typography and readability |

Raw datasets are stored separately from cleaned datasets
to preserve the original source information.

## Environment Setup

The project uses Conda for dependency management due to
technical difficulties with uv on Windows.

To recreate the project environment:

    conda env create -f environment.yml
    conda activate final-project
    jupyter lab

Select the Python (Final Project) kernel when opening
the notebooks in JupyterLab.

### Reproducing the Data Preparation and Database

1. Create and activate the Conda environment.
2. Download the original datasets listed in Data Sources and place them
   in `data/raw/`.
3. Open JupyterLab from the project directory and run notebooks 01–05b
   in order.
4. Run Notebook 06 to integrate the cleaned datasets. Its diagnostic
   comparison with the additional TMDB download uses
   `TMDB_movie_dataset_updated.csv`; this comparison did not contribute
   records to the final population.
5. Execute `sql_scripts/create.sql` in MySQL Workbench against a fresh
   project schema.
6. Create a local `.env` file in the project root with your MySQL
   connection settings (never commit credentials):

   ```dotenv
   MYSQL_HOST=localhost
   MYSQL_PORT=3306
   MYSQL_USER=your_username
   MYSQL_PASSWORD=your_password
   MYSQL_DATABASE=beyond_disney
   ```

7. Run Notebook 07 to prepare and import the six relational tables into
   the empty schema. Do not rerun the import against populated tables.
8. Run Notebook 08 to apply visual style classifications. The mapping
   uses generated film identifiers; verify that these still correspond
   to the intended titles before applying it to a rebuilt dataset.
9. Verify the pre-review snapshot matches the rebuilt data before running 08b.
   Notebook 08b reads `data/audit/pre_review/`; Notebook 08c reads the
   `pre_enrichment/films.csv` snapshot. Both apply film-ID-specific changes.
   If rebuilding from newer sources, review all ID/title mappings and regenerate
   the relevant backups deliberately; do not blindly reuse old snapshots.
10. Run 08b and 08c in order against the appropriate pre-correction database;
    verify the final relational counts and run `sql_scripts/validate.sql`.
11. Run 08d with the six Netflix workbooks, then 09 to generate the EDA and
    Tableau exports.
12. Open Tableau and connect the exported CSVs as separate data sources, keeping
    their grains distinct. For EDA alone, start with the final relational CSVs
    and the two streaming outputs (where access is permitted); no MySQL connection
    is needed for Notebook 09.

13. Optionally, use Notebook 10 to regenerate the presentation-specific figures
    in `figures/presentation/` after the analytical outputs are available.
    This is a presentation refinement, not a required data preparation step.

The saved notebook outputs document the original analysis snapshot. Full
reproduction requires source access, matching versions and careful review of
manual mappings. The complete pipeline has not been rerun from scratch here.

Cleaned and relational datasets are exported to `data/clean/` and
`data/relational/`. External datasets and Wikipedia pages may change,
so reproducing the extraction at a later date may result in different
counts, identifiers or table structures.

## Methodology

1. Business problem definition
2. Data acquisition
3. Initial data exploration
4. Data cleaning and preparation
5. Additional data collection through web scraping
6. Data integration and validation
7. Relational database design and implementation
8. Visual style case study
9. Initial EDA and manual data quality review
10. Targeted financial enrichment and database synchronisation
11. Supplementary streaming analysis
12. Final EDA and Python visualisation
13. Tableau dashboard development
14. Business recommendations

## Findings and Recommendations

### Main Findings

- Recorded films increased from 148 in 2001 to 488 in 2025, peaking at
  554 in 2023. This reflects the integrated dataset, not verified global totals.
- Among 428 financially documented films, median budget is $39.50M, median
  revenue $64.27M and median revenue-to-budget ratio 1.96x. Budget and revenue
  have a Pearson correlation of 0.67. The restricted sensitivity sample of 404
  films yields a median ratio of 2.01x and correlation of 0.66.

| Production budget category | Films | Median ratio | Matched award recognition |
| --- | ---: | ---: | ---: |
| Micro (up to $5M) | 82 | 1.38x | 4.88% |
| Low (over $5–20M) | 86 | 0.90x | 13.95% |
| Mid (over $20–50M) | 75 | 1.63x | 18.67% |
| High (over $50–100M) | 104 | 2.64x | 41.35% |
| Blockbuster (over $100M) | 81 | 2.86x | 69.14% |

- Among genres with at least ten complete financial records, excluding the
  generic Animation label, Comedy (2.49x, n=249), Family (2.19x, n=310) and
  Adventure (2.15x, n=238) provide relevant commercial benchmarks.
- Selected studio portfolios show distinct success profiles: Illumination
  (8.46x median ratio, 13 financial films), Pixar (3.78x, 24 financial films)
  and Laika Entertainment (100% matched recognition across six associated
  films). Disney and Pixar are included as benchmarks, not excluded by the title.
- The award dataset contains 428 nominations and 88 wins for 207 unique films.
  Recognised films have higher average IMDb ratings (7.21 vs 6.21) and higher
  median commercial ratios (3.24x, n=129 vs 1.55x, n=299). Their budgets are
  also substantially larger. In the high-budget category, recognised films
  have a median ratio of 3.84x (n=43) versus 2.54x (n=61).

### Animation Techniques and Visual Styles

Among classified films, CGI's share rises from 30.61% in 2001–2005 to 44.85%
in 2021–2025; 2D animation declines from 61.63% to 42.91%, and Mixed Animation
rises from 1.22% to 5.05%. These are shares of classified records only.

| Technique | Films | Financial films | Median ratio | Median IMDb | Recognition |
| --- | ---: | ---: | ---: | ---: | ---: |
| CGI | 748 | 199 | 2.68x | 6.00 | 12.17% |
| 2D Animation | 809 | 49 | 1.53x | 6.60 | 4.82% |
| Stop-Motion | 49 | 16 | 1.54x | 6.80 | 42.86% |
| Mixed Animation | 48 | 7 | 2.46x | 6.75 | 16.67% |
| Animation / Live Action | 64 | 25 | 2.92x | 5.70 | 14.06% |

The remaining nine classified films belong to Rotoscope or Other. In the
40-film visual style sample, conventional 3D has a median budget of $170M
and ratio of 5.20x (10 financial films); graphic/comic styles have a median
budget of $85M and ratio of 3.65x (four financial films). Painterly/illustrative
films have the highest median IMDb rating (8.0). Two painterly CGI examples
provide useful case benchmarks, not evidence of a causal style advantage:

| Film | Budget | Reported revenue | Ratio | IMDb | Nominations / wins |
| --- | ---: | ---: | ---: | ---: | ---: |
| Puss in Boots: The Last Wish | $90M | $482.13M | 5.36x | 7.9 | 3 / 0 |
| The Wild Robot | $78M | $335.22M | 4.30x | 8.1 | 5 / 1 |

### Streaming Findings

Within the 22-film Netflix sample, KPop Demon Hunters records 863.7M viewing
hours in 2025; Leo records 399.8M across five observed periods without matched
nominations. The Mitchells vs. the Machines records 179.5M across six periods.
Klaus records 69M hours, 83.9% in the second halves of 2023–2025, consistent
with recurring seasonal engagement (the reports cannot isolate Christmas).
Award-recognised films (n=14) have higher mean IMDb ratings (7.02 vs 6.28), but
lower median average hours per observed period (16.87M vs 26.74M, n=8 without
matched nominations). Unequal exposure limits direct comparisons.

### Strategic Recommendations

Investigate a stylised CGI family adventure with comedic elements, using a
historical high-budget range (over $50M up to $100M) as an initial planning
benchmark rather than a fixed future budget. Painterly and graphic approaches
offer creative references; stop-motion provides an artistic benchmark.
Compare theatrical and streaming distribution options, including sustained
catalogue engagement and seasonal storytelling, without equating viewing hours
with revenue. Test audience demand, creative feasibility, production costs,
marketing and distribution economics before committing funds. These are
historically informed opportunities, not predictions for 2030–2031.

### Tableau Dashboards

[Explore the published workbook on Tableau Public](https://public.tableau.com/app/profile/telma.guerreiro/viz/Book1_17969122819400/VisualStyle).

The local workbook is stored at [`tableau/Beyond Disney.twb`](tableau/Beyond%20Disney.twb).
The published Tableau Public URL remains unchanged.

The workbook contains three complementary dashboards:

| Dashboard | Analytical purpose |
| --- | --- |
| Market & Investment | Recorded film activity, financial KPIs, commercial performance and award recognition by budget |
| Studios & Genres | Studio commercial and artistic positioning, studio recognition and genre commercial performance |
| Creative & Artistic | Animation technique evolution, technique-specific commercial and artistic comparisons, and the visual style case study |

The dashboards use separate analytical data sources to preserve their levels of detail. Financial comparisons use complete financial records; sample sizes and coverage limitations remain essential to interpretation. Revenue-to-budget ratios are expressed as multiples (x): 2.64x means reported worldwide revenue is 2.64 times production budget, not a profit or ROI measure.

The supplementary Netflix streaming analysis remains in Notebook 08d and the presentation; it is not a fourth Tableau dashboard. Python provides the exploratory analysis and static visualisations, while Tableau supports interactive exploration.

The public link is supplied by the project author. Third-party data usage and redistribution conditions remain applicable to published workbooks.

## Final Presentation

The final presentation was delivered on 11 December 2026, with a ten-minute
presentation and a separate one-minute Tableau demonstration allocated.
The 13-slide PowerPoint Show follows a cinematic narrative, opening with
Disney's historical position in animation and returning to the investment
question in the conclusion.

The presentation opens with an award-history comparison: as reported in the
slides, Disney or Pixar won 12 of 17 Best Animated Feature Oscars for film
years 2001–2017 and 3 of 8 for 2018–2025. The opening highlights
that none of the last four awards in that comparison went to Disney or Pixar,
referencing Pinocchio, The Boy and the Heron, Flow and KPop Demon Hunters.
The slides also report a decline
in their combined share of wins across the Oscars, Annies and BAFTAs from
62% to 19%. These are presentation-level descriptive comparisons of selected
awards, not measures of market share or comprehensive studio performance.

The presentation addresses five stakeholder questions:

| Question | Evidence-based direction |
| --- | --- |
| How much should we invest? | Investigate the historical high-budget category (over $50M to $100M), not a fixed future budget. |
| What kind of story? | Family adventure with comedic elements. |
| Which animation technique? | CGI as the primary production approach to investigate; stop-motion as an artistic benchmark. |
| Which visual style? | Distinctive stylised aesthetics, with painterly CGI case examples. |
| How should we distribute it? | Evaluate theatrical and streaming options, including catalogue longevity. |

The presentation explains the use of medians to reduce the influence of
extreme hits. It contrasts the high-budget category (median budget $79M;
median revenue-to-budget ratio 2.64x) with blockbusters (median budget $150M;
ratio 2.86x), as reported in the presentation. This is a comparison of
production spending and gross revenue multiples, not equivalent profit or
a quantified measure of investment risk. Each question uses its own
available-data sample.

The presentation uses analytical visualisations, film examples, the relational
database methodology and a supplementary Netflix case study. Tableau supports
interactive exploration separately. The recommended next step is to prototype
the visual direction, test it with audiences and assess production costs for
the planned release window. No forecast or causal claim is made.

Presentation deliverables in `slides/`: [PowerPoint](slides/Beyond-Disney-final-project.pptx),
[PDF](slides/Beyond-Disney-final-project.pdf) and
[PowerPoint slideshow](slides/Beyond-Disney-presentation-mode.ppsx).

Following presentation feedback, selected Python graphs were regenerated with
larger fonts and improved label positioning using Notebook 10. The updated
figures are stored separately in `figures/presentation/`, preserving the original
EDA figures and analytical results.
Film imagery and other third-party presentation media remain subject to their
respective rights and usage conditions.

## Project Status

Completed and presented on 11 December 2026. All analytical and presentation
stages are complete.

- [x] Business problem definition
- [x] Data acquisition
- [x] Initial data exploration
- [x] TMDB preliminary cleaning
- [x] Academy Awards cleaning
- [x] IMDb cleaning
- [x] Annie Awards and BAFTA collection and cleaning
- [x] Animation technique collection and standardisation
- [x] Data integration and final validation
- [x] Relational table preparation
- [x] Entity-Relationship Model (ERM)
- [x] Entity-Relationship Diagram (ERD)
- [x] MySQL database implementation and import
- [x] Visual style case study classification
- [x] Manual data quality review
- [x] Financial enrichment
- [x] Streaming engagement case study
- [x] Exploratory data analysis
- [x] Tableau analytical dataset exports
- [x] Tableau dashboards and Tableau Public publication
- [x] Evidence-based business recommendations
- [x] Final presentation and delivery

### Development Log

#### 4 December 2026

- Defined the project topic, business problem and objectives.
- Selected the Business Analytics track.
- Identified and acquired the original datasets.
- Created an isolated Conda environment with Python 3.12.
- Configured JupyterLab and registered the project kernel.
- Initialised the local Git repository.
- Created the project directory structure.
- Completed initial data exploration.
- Started TMDB data cleaning.

#### 5–7 December 2026

- Completed preliminary TMDB data cleaning.
- Assessed financial data availability and studio coverage.
- Cleaned and compared the Academy Awards datasets.
- Investigated duplicate nominations and missing values.
- Selected the primary Academy Awards dataset.
- Cleaned IMDb Basics and IMDb Ratings.
- Investigated discrepancies in title classifications.
- Expanded the artistic recognition analysis to include
  Annie Awards and BAFTA nominations.
- Collected additional award records through web scraping.
- Resolved extraction issues caused by differences in
  HTML formatting and merged table cells.
- Validated and exported the preliminary cleaned datasets.

#### 8 December 2026

- Updated project documentation to reflect completed
  data collection and preparation.
- Collected and standardised animation techniques from Wikipedia.
- Resolved duplicate identifiers and validated film classifications.
- Identified outdated recent TMDB metadata and tested a second download.
- Expanded the film population with eligible IMDb-only records.
- Integrated audience ratings, award nominations and animation techniques.
- Prepared and validated six relational tables.
- Designed the ERM and ERD and implemented the MySQL schema.
- Imported and validated 48,313 database records before the manual data
  quality review. Following the subsequent review and corrections, the final
  database contains 48,145 records across six relational tables.
- Classified 40 films by visual style and updated the database and CSV.
- Updated documentation to reflect completed data preparation and limitations.

#### 9 December 2026

- Investigated suspicious records during initial EDA and documented exclusions.
- Removed 34 films, corrected unreliable financial values and synchronised MySQL.
- Preserved audit snapshots and enriched 15 films with 22 missing financial values.
- Combined six Netflix reports and analysed 22 selected animated films.
- Completed EDA, sensitivity analysis, studio, genre, awards, technique and style comparisons.
- Exported seven Tableau datasets and documented preliminary strategic findings.
- Streamlined SQL scope to database creation and validation after assessment clarification.
- Prepared raw dataset access documentation and began Tableau KPI worksheets.

#### 10 December 2026

- Completed the industry activity and budget performance worksheets in Tableau.
- Updated project documentation, final analytical coverage and limitations.
- Completed the Market & Investment, Studios & Genres and Creative & Artistic dashboards and published the workbook on Tableau Public.
- Retained streaming analysis in Python and the presentation rather than creating a fourth dashboard.
- Prepared the presentation and documented strategic recommendations.

#### 11 December 2026

- Finalised the 13-slide cinematic presentation around five stakeholder questions.
- Included the historical Disney/Pixar award comparison, Python analytical findings, film case studies and supplementary streaming analysis.
- Delivered the final project presentation.
- Completed the project documentation, preserving analytical limitations and reproducibility instructions.

#### 11–12 December 2026 — Post-presentation refinements

- Incorporated feedback received following the final project presentation.
- Created presentation-specific visualisations with larger fonts,
  improved label positioning and enhanced readability.
- Preserved the original exploratory analysis and analytical outputs.
- Updated the presentation and exported a PDF version.
- Added Notebook 10 to document the presentation visualisation workflow.
- Renamed the local Tableau workbook to `Beyond Disney.twb`.
- Removed unnecessary temporary files and the unused empty Notebook 05c.
- Finalised repository organisation and documentation.

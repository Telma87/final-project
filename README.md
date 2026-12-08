# Beyond Disney: 25 Years of Animated Cinema

*Using historical industry trends to inform the future of animated film production.*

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

The project considers two complementary dimensions of success:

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

## Analytical Objectives

### Market and Competitive Evolution

- Analyse the evolution of the animation industry between
  2001 and 2025.
- Investigate changes in studio competition, production
  volume and box office share.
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

## Expected Business Value

The project aims to provide evidence-based recommendations
to support long-term investment decisions, budget allocation,
creative direction and competitive positioning for the
development of a new animated feature film.

The analysis will identify historical patterns and strategic
opportunities rather than attempt to guarantee or precisely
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

The integrated population contains 9,326 films from TMDB and IMDb,
including eligible theatrical, television and direct-to-video productions.
The visual style case study covers 40 selected films released between
2010 and 2024, within the planned 2010–2025 selection window.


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

## Data Sources

The project combines movie metadata, financial information,
audience ratings and award nomination records from multiple
sources.

### TMDB

- [TMDB Movies Dataset](https://www.kaggle.com/datasets/asaniczka/tmdb-movies-dataset-2023-930k-movies)

Provides movie titles, release dates, genres, production
companies, production countries, budgets, worldwide revenue
and audience ratings.

### Academy Awards

- [The Oscar Award Dataset](https://www.kaggle.com/datasets/unanimad/the-oscar-award)

Two award datasets are compared during data preparation.
The more detailed dataset is selected as the primary source
due to its IMDb identifiers and additional nomination details.

### IMDb

- [IMDb Non-Commercial Datasets](https://developer.imdb.com/non-commercial-datasets/)

The following datasets are used:

- `title.basics.tsv`: title classifications, release years,
  runtimes and genres.
- `title.ratings.tsv`: audience ratings and vote counts.

IMDb identifiers are used to connect movie metadata,
audience ratings and Academy Award records.

### Annie Awards

Nomination and winner records are collected from Wikipedia
using web scraping.

- [Best Animated Feature](https://en.wikipedia.org/wiki/Annie_Award_for_Best_Animated_Feature)
- [Best Animated Feature – Independent](https://en.wikipedia.org/wiki/Annie_Award_for_Best_Animated_Feature_%E2%80%93_Independent)

The Independent Feature category provides additional
recognition of independent animated productions.

### BAFTA

- [BAFTA Award for Best Animated Film](https://en.wikipedia.org/wiki/BAFTA_Award_for_Best_Animated_Film)

Nomination and winner records are collected from Wikipedia
to provide an additional perspective on artistic recognition
from the British film industry.

### Animation Techniques

- [Wikipedia — lists of animated feature films](https://en.wikipedia.org/wiki/Lists_of_animated_feature_films)
- Annual lists for 2001–2025 (e.g. [2025](https://en.wikipedia.org/wiki/List_of_animated_feature_films_of_2025)).

Animation technique labels and supporting production information are
collected from annual film tables. Visual styles are separately assigned
through manual analytical classification of selected films.

## Data Preparation

### Initial Data Exploration

The original datasets are inspected to understand their
structure, dimensions, data types, available variables
and potential relationships.

IMDb identifiers are identified as the primary connection
between the movie and Academy Awards datasets.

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

| Integrated measure | Records / films |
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

| Table | Primary key | Records |
| --- | --- | ---: |
| films | film_id | 9,326 |
| studios | studio_id | 4,036 |
| genres | genre_id | 23 |
| film_studios | film_id, studio_id | 10,828 |
| film_genres | film_id, genre_id | 23,672 |
| nominations | nomination_id | 428 |
| **Total** | | **48,313** |

Primary keys, composite keys, foreign keys and imported record counts
are validated. External IMDb and TMDB identifiers are unique when
available. The database is named `beyond_disney`.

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

All 40 films have IMDb ratings; 26 have both budget and revenue.
Five have unknown animation technique labels. Visual style is
retained separately from technique, and unclassified films remain null.
The classifications are exported to `data/clean/visual_styles.csv`
and incorporated into `data/relational/films.csv` and MySQL.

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

After integration, 428 of 9,326 films (4.59%) have both budget and
revenue. IMDb-only additions do not provide financial information.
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

Known animation techniques cover 1,727 films (18.52% of the integrated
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

## Project Structure

    final-project/
    ├── data/
    │   ├── raw/
    │   ├── clean/
    │   └── relational/
    ├── notebooks/
    ├── figures/
    ├── slides/
    ├── sql_scripts/
    ├── dashboard/
    ├── environment.yml
    ├── .gitignore
    └── README.md

### Notebooks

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
| `09_exploratory_data_analysis.ipynb` | Planned exploratory data analysis |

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
9. Run `sql_scripts/validate.sql` to verify the populated database,
   if saved locally.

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
9. Exploratory data analysis and Python visualisation
10. SQL business analysis
11. Tableau dashboard development
12. Business recommendations

## Findings and Recommendations

To be completed following data analysis.

## Project Status

In development.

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
- [ ] Exploratory data analysis
- [ ] SQL business queries
- [ ] Tableau dashboard
- [ ] Business recommendations
- [ ] Final presentation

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
- Imported and validated 48,313 database records.
- Classified 40 films by visual style and updated the database and CSV.
- Updated documentation to reflect completed data preparation and limitations.
# Film Distribution Analysis by Genre
### Tracking Hollywood's Genre Shifts and Profitability Trends, 2000–2023

---

## Overview

The summer of 2023 raised a provocative question at the box office: as audiences turned toward *Oppenheimer* and *Barbie* and away from superhero fare, was it an anomaly or the start of a lasting shift? This project investigates the longer arc of that question by analyzing how the distribution of films by genre — and their relative profitability — has changed across the top 200 domestic box office releases each year from 2000 to 2023.

The analysis combines three data sources: IMDB genre data (downloaded directly via their non-commercial dataset API), Box Office Mojo annual revenue data (manually collected), and production budget data from The Numbers. Data preparation was performed in Excel; the primary analysis was conducted in R using `dplyr`, `ggplot2`, and correlation testing.

---

## How It Works

| Step | Description |
|---|---|
| **1. Revenue Data Collection** | Top 200 domestic box office results for each year (2000–2023) manually collected from Box Office Mojo into Excel, with re-releases flagged and removed |
| **2. Budget Data Collection** | Production budgets for 6,478 films manually compiled from The Numbers into Excel, then cleaned of text formatting artifacts (currency symbols, commas, non-breaking spaces) |
| **3. Title Matching** | A "Title Fix" lookup table reconciled title differences between data sources — colons, roman numerals, foreign characters, and alternate translations |
| **4. IMDB Genre Download** | IMDB's public `.gz` datasets downloaded directly into R, filtered to English-language movies since 2000, with genre fields split into boolean indicator columns for 20+ genres |
| **5. Data Join** | Revenue and budget data (from Excel) joined with IMDB genre data in R on a year+title composite key, producing ~3,400 matched records spanning 2000–2023 |
| **6. Genre Summaries** | Year-by-year summary statistics computed for each of 20 genres, stratified by studio size: count of movies, budget share, gross share, and gross-to-budget ratios |
| **7. Correlation Analysis** | Pearson correlations between year and genre representation/profit metrics, stratified by studio size tier (Major, Medium, Small) |

---

## Key Findings

- **Major studios have shifted dramatically toward Action, Adventure, and Animation** since 2000. Action's share of major studio budgets rose from ~40% to ~60%; Adventure climbed from ~30% to over 70%.
- **Comedy, Drama, and Romance are in sharp decline at major studios.** Drama fell from 40% of major studio budgets to under 20% by the early 2020s; Romance dropped from ~15% to ~2.5%.
- **Medium studios have partially filled the gap.** While major studios retreated from drama and comedy, medium studios increased spend in those genres — suggesting a structural split in industry strategy.
- **Genre shift does not explain profitability trends.** Pre-2020, worldwide gross-to-budget ratios were rising across *all* genres at major studios, not just the ascendant action-heavy ones. The 2020 pandemic hit every genre equally.
- **Horror is the standout exception.** Horror maintained gross-to-budget ratios as high as 10×, reinforcing the genre's reputation for outsized returns on modest budgets.
- **Profitability growth was driven by international markets.** Pre-pandemic improvements in gross-to-budget ratios appeared in worldwide returns, not domestic box office — which stayed flat or oscillated throughout the period.

---

## Project Structure

```
film-by-genre-analysis/
│
├── film_by_genre_analysis.Rmd         # Full R Markdown analysis with narrative and code
├── film_by_genre_analysis.R           # Standalone R script version
├── final_title_table.xlsx             # Clean dataset: revenue + budget + genre (2000–2023, ~3,400 records)
├── Box Office Mojo yearly movie with gross.xlsx   # Source revenue data (manually collected)
│
├── Budget Table snapshot.jpg          # Data preparation screenshots
├── Final Excel.jpg                    #   embedded in the analysis document
├── Movies with Budget by year.jpg
├── ReRelease.jpg
├── Revenue data final snapshot.jpg
├── Revenue data snapshot.jpg
└── Title fix snapshot.jpg
```

> **Note on data:** The IMDB genre data is downloaded at runtime from [datasets.imdbws.com](https://datasets.imdbws.com/) — no local file is required for that step. The production budget data from The Numbers was manually compiled and is embedded in `final_title_table.xlsx`. The analysis section reads from a CSV version of this file; see Setup below.

---

## Requirements

- R 4.x or later
- RStudio (recommended for rendering the R Markdown file)
- R packages: `dplyr`, `tidyr`, `ggplot2`, `readxl`, `data.table`, `R.utils`

---

## Setup

1. Clone the repository
2. Export `final_title_table.xlsx` to `final_title_table.csv` in the same directory (File → Save As → CSV in Excel)
3. Open `film_by_genre_analysis.Rmd` in RStudio and knit to PDF, or run `film_by_genre_analysis.R` as a standalone script

> The data collection steps (IMDB download, Excel join) are marked `eval=FALSE` in the R Markdown and do not run automatically — they document the data preparation methodology. The analysis section starts from the pre-built `final_title_table.csv`.

---

## Technologies

| Technology | Use |
|---|---|
| R / RStudio | Primary analysis environment |
| R Markdown | Reproducible analysis document with embedded code and narrative |
| `ggplot2` | Faceted line charts for genre trends by studio tier |
| `dplyr` / `tidyr` | Data manipulation, reshaping, and summarization |
| `readxl` / `data.table` / `R.utils` | Excel and compressed IMDB dataset ingestion |
| Excel | Manual data collection, cleaning, and title-matching lookup tables |
| IMDB Non-Commercial Datasets | Genre metadata for English-language films since 2000 |
| Box Office Mojo | Annual domestic top-200 revenue data (manually scraped) |
| The Numbers | Production budget data (manually compiled) |

---

## Academic Context

This project was developed for **DSC 520** (Data Analysis) at John Carroll University as a multi-week capstone analysis. It demonstrates multi-source data collection and joining, Excel-based data cleaning, R-based exploratory data analysis, Pearson correlation testing, and visual trend analysis — applied to an empirical question about how Hollywood's genre priorities have shifted over two decades.

---

*Data retrieved from Box Office Mojo, The Numbers, and IMDB, February–March 2024. All box office figures are in USD.*

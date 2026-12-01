# footballAnalytics

Version 0.1.0

An R package for evaluating college football wide receivers, with a
focus on Group-of-Six (G6) to Power-Four (P4) transfers.

Developed for college football player personnel departments, recruiting
staffs, scouts, and sports analytics professionals.

## Features

- Calculate catch rate and yards per reception
- Calculate and rank wide receiver evaluation scores
- Compare prospects with historical G6-to-P4 transfers
- Summarize historical transfer production outcomes
- Evaluate receiving efficiency and peer percentiles
- Generate HTML scouting reports and visualizations

## Historical Data

The included `model_data` dataset contains 67 historical G6-to-P4 wide
receiver transfers from 2023 through 2025 and 78 variables derived from
Pro Football Focus (PFF) data.

## Installation

``` r

install.packages("remotes")
remotes::install_github(
  "williamwachhorst2027/MSDS-Package-Project-Wachhorst",
  build_vignettes = TRUE
)
```

## Example 1: Explore Historical Transfers

``` r

library(footballAnalytics)
data(model_data)
dim(model_data)
head(model_data)
```

## Example 2: Evaluate a Transfer Prospect

``` r

evaluate_transfer_wr(
  player_name = "Example Receiver",
  grade = 82.5,
  yards_per_snap = 2.75,
  receiving_snaps = 425
)

find_wr_comparisons(grade = 82.5, n = 5)
```

## Example 3: Generate Scouting Reports

``` r

generate_wr_reports(
  "Example Receiver",
  82.5, 2.75, 425
)
```

This workflow generates a concise HTML scouting card, a detailed HTML
report, and supporting visualizations in the current working directory.

## Documentation

All 12 public functions and the historical dataset include R help
documentation.

``` r

help(package = "footballAnalytics")
?model_data
?generate_wr_reports
```

A vignette provides three reproducible use cases:

``` r

vignette("transfer-receiver-evaluation",
         package = "footballAnalytics")
```

## Testing and Validation

Version 0.1.0 passed 46 automated test assertions covering normal
inputs, edge cases, expected errors, historical comparisons, and
successful scouting report generation.

R CMD check: 0 errors, 0 warnings, 0 notes.

## Limitations

Historical comparisons provide context rather than precise predictions
of future P4 production. The historical sample is relatively small, and
transfer outcomes are influenced by playing opportunities, injuries,
offensive systems, and other contextual factors.

The package is intended to supplement, not replace, traditional film
scouting and personnel evaluation.

## Author

William Wachhorst

Northwestern University

## License

MIT

# Evaluating College Football Transfer Receivers

## Introduction

The footballAnalytics package supports college football player personnel
departments, scouts, and analysts in evaluating wide receivers
transferring from Group-of-Six (G6) to Power-Four (P4) programs.

The package combines receiving statistics, historical transfer
comparisons, peer evaluations, and automated scouting reports to provide
additional context alongside traditional film evaluation.

## Use Case 1: Exploring Historical Transfers

The included model_data dataset contains 67 historical wide receiver
transfers from 2023 through 2025, with 78 variables describing player
performance.

``` r

data(model_data)
dim(model_data)
#> [1] 67 78
head(model_data[, c("player_name", "g6_grade",
                    "p4_target_yards")])
#>        player_name g6_grade p4_target_yards
#> 1   Bradley Rozner     70.2             213
#> 2 Corey Crooms Jr.     75.8             376
#> 3     Dante Cephas     82.7             246
#> 4  Darius Lassiter     71.5             390
#> 5  Devontez Walker     77.0             717
#> 6   Elijah Spencer     81.0              65
summary(model_data$g6_grade)
#>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#>   54.50   65.20   72.00   72.06   77.80   90.50
```

A scatterplot can help users examine the relationship between receiving
grades before transferring and receiving production after transferring.

``` r

plot(model_data$g6_grade,
     model_data$p4_target_yards,
     xlab = "G6 Receiving Grade",
     ylab = "P4 Receiving Yards",
     main = "Historical Transfer Performance",
     pch = 19, col = "steelblue")
```

![](transfer-receiver-evaluation_files/figure-html/historical-plot-1.png)

The variation in outcomes illustrates why receiving grade alone should
not be treated as a precise predictor of future production.

## Use Case 2: Evaluating a Transfer Prospect

Suppose a recruiting department is evaluating a receiver with an 82.5
receiving grade, 2.75 yards per receiving snap, and 425 receiving snaps.

First, identify five comparable historical transfers.

``` r

find_wr_comparisons(grade = 82.5, n = 5)
#>      player_name transfer_year    g6_team    p4_team g6_grade g6_yards_per_snap
#> 1 Eric McAlister          2024   BOISE ST        TCU     82.5          2.930464
#> 2   Dante Cephas          2023 KENT STATE PENN STATE     82.7          3.194553
#> 3   Devonte Ross          2025       TROY PENN STATE     81.9          2.659033
#> 4   Jabre Barber          2024       TROY  TEXAS A&M     81.8          2.648794
#> 5  Jamari Thrash          2023   GA STATE LOUISVILLE     81.5          2.817961
#>   p4_target_yards grade_difference
#> 1             762              0.0
#> 2             246              0.2
#> 3             501              0.6
#> 4             392              0.7
#> 5             913              1.0
```

Next, evaluate how the prospect compares with historical peers in
receiving efficiency and playing experience.

``` r

compare_wr_profile(82.5, 2.75, 425)
#>                    metric prospect peer_average percentile
#>  Yards per Receiving Snap     2.75         2.74       50.0
#>           Receiving Snaps   425.00       356.94       72.2
```

The complete evaluation combines historical production outcomes with
peer comparisons.

``` r

evaluation <- complete_wr_evaluation(
  "Example Receiver", 82.5, 2.75, 425
)
#> 
#> ====================================
#> G6 TO P4 WR TRANSLATION REPORT
#> ====================================
#> Player: Example Receiver 
#> G6 Receiving Grade: 82.5 
#> G6 Yards Per Snap: 2.75 
#> G6 Receiving Snaps: 425 
#> 
#> HISTORICAL P4 PRODUCTION
#> Comparisons: 18 
#> Average Yards: 571.1 
#> Median Yards: 556.5 
#> Middle 50%: 254 - 884.8 yards
#> 10th-90th Percentile: 217 - 963.9 yards
#> 
#> HISTORICAL SUCCESS RATES
#> 500+ Yards: 55.6 %
#> 750+ Yards: 38.9 %
#> 1000+ Yards: 11.1 %
#> 
#> CLOSEST HISTORICAL COMPARISONS
#>     player_name transfer_year    g6_team    p4_team g6_grade g6_yards_per_snap
#>  Eric McAlister          2024   BOISE ST        TCU     82.5          2.930464
#>    Dante Cephas          2023 KENT STATE PENN STATE     82.7          3.194553
#>    Devonte Ross          2025       TROY PENN STATE     81.9          2.659033
#>    Jabre Barber          2024       TROY  TEXAS A&M     81.8          2.648794
#>   Jamari Thrash          2023   GA STATE LOUISVILLE     81.5          2.817961
#>  Elijah Spencer          2023  CHARLOTTE  MINNESOTA     81.0          2.218750
#>      Tre Harris          2023    LA TECH   OLE MISS     80.5          2.274882
#>    Caullin Lacy          2024  S ALABAMA LOUISVILLE     85.0          3.011287
#>    O'Mega Blake          2025  CHARLOTTE   ARKANSAS     80.0          3.213178
#>  Gage Larvadain          2024   MIAMI OH S CAROLINA     79.6          2.960177
#>  p4_target_yards grade_difference
#>              762              0.0
#>              246              0.2
#>              501              0.6
#>              392              0.7
#>              913              1.0
#>               65              1.5
#>             1029              2.0
#>              196              2.5
#>              800              2.5
#>              226              2.9
#> 
#> Note: Historical benchmarks, not forecasts.
#> 
#> ====================================
#> G6 STATISTICAL PEER COMPARISON
#> ====================================
#>                    metric prospect peer_average percentile
#>  Yards per Receiving Snap     2.75         2.74       50.0
#>           Receiving Snaps   425.00       356.94       72.2
```

These results can help scouts contextualize a prospect before conducting
further film evaluation.

## Use Case 3: Generating a Scouting Report

Recruiting departments may need to communicate evaluation results to
coaches who do not regularly work with R. The generate_wr_reports
function creates HTML scouting reports and supporting visualizations.

``` r

report_dir <- tempfile("scouting_reports_")
dir.create(report_dir)
withr::with_dir(report_dir, {
  generate_wr_reports(
    "Example Receiver", 82.5, 2.75, 425
  )
})
#>                    metric prospect peer_average percentile
#>  Yards per Receiving Snap     2.75         2.74       50.0
#>           Receiving Snaps   425.00       356.94       72.2
#> 
#> Reports created successfully:
#> Example_Receiver_Scouting_Card.html 
#> Example_Receiver_Detailed_Report.html
#> 
#> Three charts created successfully:
#> Example_Receiver_Production.png
#> Example_Receiver_Percentiles.png
#> Example_Receiver_Comparisons.png
#> 
#> Updated detailed report: Example_Receiver_Detailed_Report.html 
#> 
#> ====================================
#> WR EVALUATION COMPLETE
#> ====================================
#> Player: Example Receiver 
#> Scouting card and detailed report ready.
list.files(report_dir)
#> [1] "Example_Receiver_Comparisons.png"     
#> [2] "Example_Receiver_Detailed_Report.html"
#> [3] "Example_Receiver_Percentiles.png"     
#> [4] "Example_Receiver_Production.png"      
#> [5] "Example_Receiver_Scouting_Card.html"
```

The resulting scouting card provides a concise overview, while the
detailed report includes additional historical comparisons and
visualizations.

To reproduce a visualization with different inputs, consider another
hypothetical prospect.

``` r

peers <- find_wr_comparisons(grade = 85, n = 5)
barplot(peers$p4_target_yards,
        names.arg = seq_len(nrow(peers)),
        xlab = "Historical Comparison",
        ylab = "P4 Receiving Yards",
        main = "Historical Comparisons for an 85 Grade",
        col = "steelblue")
```

![](transfer-receiver-evaluation_files/figure-html/alternative-prospect-1.png)

## Limitations and Interpretation

The historical dataset is relatively small, and transfer outcomes are
influenced by injuries, playing opportunities, offensive systems,
competition, and other factors.

Historical comparisons should therefore be interpreted as descriptive
context rather than guaranteed predictions of future performance.

The package is intended to supplement, not replace, traditional scouting
and film evaluation.

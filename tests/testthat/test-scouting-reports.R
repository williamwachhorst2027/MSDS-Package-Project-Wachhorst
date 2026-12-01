test_that("transfer scores are calculated and ranked", {
  players <- data.frame(
    "REC GRD" = c(90, 70, 50),
    "REC SNP" = c(400, 400, 400),
    "TGT" = c(80, 80, 80),
    "REC" = c(65, 50, 30),
    "REC YDS" = c(1000, 600, 300),
    "REC 1D" = c(50, 35, 15),
    check.names = FALSE
  )
  result <- transfer_wr_score(players)
  expect_equal(nrow(result), 3)
  expect_equal(result$evaluation_rank, 1:3)
  expect_equal(result$evaluation_score, c(100, 50, 0))
  players[["REC SNP"]][1] <- -1
  expect_error(transfer_wr_score(players), "negative")
})

test_that("translation reports summarize historical outcomes", {
  result <- wr_translation_report(model_data, 82.5)
  expect_equal(nrow(result), 1)
  expect_true(result$comparisons > 0)
  expect_true(result$p25_yards <= result$median_p4_yards)
  expect_true(result$median_p4_yards <= result$p75_yards)
  expect_true(result$pct_500_yards >= result$pct_750_yards)
  expect_error(wr_translation_report(model_data, 200))
})

test_that("complete evaluations return both components", {
  invisible(capture.output(
    result <- complete_wr_evaluation("Test Receiver",
      82.5, 2.75, 425)))
  expect_true(is.list(result$translation))
  expect_true(is.data.frame(result$peer_comparison))
  invisible(capture.output(
    partial <- complete_wr_evaluation("Test Receiver", 82.5)))
  expect_null(partial$peer_comparison)
})

test_that("complete scouting reports generate successfully", {
  folder <- tempfile("wr_reports_")
  dir.create(folder)
  withr::local_dir(folder)
  invisible(capture.output(
    result <- generate_wr_reports("Test Receiver",
      82.5, 2.75, 425)))
  expect_true(result)
  expect_true(all(file.exists(c(
    "Test_Receiver_Scouting_Card.html",
    "Test_Receiver_Detailed_Report.html",
    "Test_Receiver_Production.png",
    "Test_Receiver_Percentiles.png",
    "Test_Receiver_Comparisons.png"))))
  html <- paste(readLines("Test_Receiver_Detailed_Report.html"),
    collapse = "\n")
  expect_true(grepl("data:image/png;base64,", html, fixed = TRUE))
})

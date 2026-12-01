test_that("historical dataset has expected structure", {
  expect_true(is.data.frame(model_data))
  expect_equal(nrow(model_data), 67)
  expect_equal(ncol(model_data), 78)
  expect_true(all(c("g6_grade", "p4_target_yards",
    "player_name", "g6_yards_per_snap") %in% names(model_data)))
})

test_that("historical comparisons are correctly ranked", {
  result <- find_wr_comparisons(grade = 82.5, n = 5)
  expect_true(is.data.frame(result))
  expect_true(nrow(result) > 0)
  expect_true(nrow(result) <= 5)
  expect_true(all(result$grade_difference <= 5))
  expect_true(all(diff(result$grade_difference) >= 0))
})

test_that("comparison functions handle unmatched grades", {
  result <- find_wr_comparisons(grade = 200)
  expect_equal(nrow(result), 0)
  expect_error(compare_wr_profile(200, 2.75, 425),
    "No historical peers found")
})

test_that("peer comparison produces valid percentiles", {
  invisible(capture.output(
    result <- compare_wr_profile(82.5, 2.75, 425)))
  expect_true(is.data.frame(result))
  expect_equal(nrow(result), 2)
  expect_true(all(result$percentile >= 0))
  expect_true(all(result$percentile <= 100))
})

test_that("transfer scoring rejects incomplete data", {
  expect_error(transfer_wr_score(data.frame(x = 1)),
    "Missing required PFF columns")
})

test_that("report generation handles missing files", {
  expect_error(embed_wr_report_charts(tempfile()),
    "Detailed HTML report not found")
  expect_error(create_wr_report_charts("Test", 200, 2, 400),
    "No historical comparisons found")
})

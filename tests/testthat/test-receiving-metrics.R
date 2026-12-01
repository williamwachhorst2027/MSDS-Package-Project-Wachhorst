test_that("catch rate calculates correctly", {
  expect_equal(catch_rate(50, 100), 50)
  expect_equal(catch_rate(75, 100), 75)
  expect_equal(catch_rate(0, 100), 0)
  expect_equal(catch_rate(100, 100), 100)
})

test_that("catch rate rejects invalid inputs", {
  expect_error(catch_rate(0, 0))
  expect_error(catch_rate(-5, 100))
  expect_error(catch_rate(110, 100))
})

test_that("yards per reception calculates correctly", {
  expect_equal(yards_per_reception(850, 50), 17)
  expect_equal(yards_per_reception(0, 10), 0)
  expect_equal(yards_per_reception(100, 1), 100)
})

test_that("yards per reception rejects invalid inputs", {
  expect_error(yards_per_reception(100, 0))
  expect_error(yards_per_reception(100, -1))
})

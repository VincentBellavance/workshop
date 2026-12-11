test_that("get_year returns the year of dates that start with the year", {
  expect_identical(get_year("2004-7-15"), 2004L)
  expect_identical(get_year("2005-7"), 2005L)
  expect_identical(get_year("2006"), 2006L)
})

test_that("get_year errors on month-day-year dates", {
  expect_error(get_year("7-15-2004"), regexp = "format")
})

test_that("get_year errors on day-month-year dates", {
  expect_error(get_year("15-7-2004"), regexp = "format")
})

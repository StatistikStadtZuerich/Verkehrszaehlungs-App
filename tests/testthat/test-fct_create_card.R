test_that("function returns bslib cards", {
  # prepare inputs (test with velo data, does not matter for the cards)
  filtered_data <- filter_data_with_inputs("VZS_ANDR", "velo_out", data_velo)

  expect_s3_class(
    create_card(
      filtered_data$cards$sum_latest_days[1, ],
      type_card = "day",
      type_fz = "Velos"
    ),
    "bslib_fragment"
  )

  expect_s3_class(
    create_card(
      filtered_data$cards$sum_current_year[1, ],
      type_card = "year",
      type_fz = "Velos"
    ),
    "bslib_fragment"
  )
})

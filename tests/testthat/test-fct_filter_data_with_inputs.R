# preparation: test with velo data
selected_loc <- "VZS_MUEH"
selected_dir <- "velo_in"

test_that("filter function returns appropriate named and typed content", {
  # (velo data is default, but set it explicitly for the test)
  withr::local_envvar(
    c("GOLEM_CONFIG_ACTIVE" = "velo")
  )
  # expect named list
  expect_named(
    filter_data_with_inputs(selected_loc, selected_dir, data_velo),
    c("df_jahre", "df_tagesgang", "cards")
  )

  # list should have 4 tibbles
  expect_s3_class(
    filter_data_with_inputs(selected_loc, selected_dir, data_velo)$df_jahre,
    c("tbl", "data.frame")
  )
  # expect_s3_class(filter_data_with_inputs(selected_loc, selected_dir, data_velo)$df_jahresgang, c("tbl", "data.frame"))
  expect_s3_class(
    filter_data_with_inputs(selected_loc, selected_dir, data_velo)$df_tagesgang,
    c("tbl", "data.frame")
  )
  expect_s3_class(
    filter_data_with_inputs(
      selected_loc,
      selected_dir,
      data_velo
    )$cards$sum_current_year,
    c("tbl", "data.frame")
  )
  expect_s3_class(
    filter_data_with_inputs(
      selected_loc,
      selected_dir,
      data_velo
    )$cards$sum_latest_days,
    c("tbl", "data.frame")
  )
})

test_that("filter function returns only one location", {
  # (velo data is default, but set it explicitly for the test)
  withr::local_envvar(
    c("GOLEM_CONFIG_ACTIVE" = "velo")
  )
  # each tibble should only contain info about that one location
  expect_equal(
    filter_data_with_inputs(selected_loc, selected_dir, data_velo)$df_jahre |>
      pull(loc_id) |>
      unique(),
    selected_loc
  )
  # expect_equal(
  #   filter_data_with_inputs(selected_loc, selected_dir, data_velo)$df_jahresgang |>
  #     pull(loc_id) |>
  #     unique(),
  #   selected_loc
  # )
  expect_equal(
    filter_data_with_inputs(
      selected_loc,
      selected_dir,
      data_velo
    )$df_tagesgang |>
      pull(loc_id) |>
      unique(),
    selected_loc
  )
  expect_equal(
    filter_data_with_inputs(
      selected_loc,
      selected_dir,
      data_velo
    )$cards$sum_current_year |>
      pull(loc_id) |>
      unique(),
    selected_loc
  )
  expect_equal(
    filter_data_with_inputs(
      selected_loc,
      selected_dir,
      data_velo
    )$cards$sum_latest_days |>
      pull(loc_id) |>
      unique(),
    selected_loc
  )
})

test_that("filter function returns one direction", {
  # (velo data is default, but set it explicitly for the test)
  withr::local_envvar(
    c("GOLEM_CONFIG_ACTIVE" = "velo")
  )
  # each tibble should only contain info about that one directtion
  expect_equal(
    filter_data_with_inputs(selected_loc, selected_dir, data_velo)$df_jahre |>
      pull(dir_id) |>
      unique(),
    selected_dir
  )
  # expect_equal(
  #  filter_data_with_inputs(selected_loc, selected_dir, data_velo)$df_jahre |>
  #   filter_data_with_inputs(selected_loc, selected_dir, data_velo)$df_jahresgang |>
  #     pull(dir_id) |>
  #     unique(),
  #   selected_dir
  # )
  expect_equal(
    filter_data_with_inputs(
      selected_loc,
      selected_dir,
      data_velo
    )$df_tagesgang |>
      pull(dir_id) |>
      unique(),
    selected_dir
  )
  expect_equal(
    filter_data_with_inputs(
      selected_loc,
      selected_dir,
      data_velo
    )$cards$sum_current_year |>
      pull(dir_id) |>
      unique(),
    selected_dir
  )
  expect_equal(
    filter_data_with_inputs(
      selected_loc,
      selected_dir,
      data_velo
    )$cards$sum_latest_days |>
      pull(dir_id) |>
      unique(),
    selected_dir
  )
})

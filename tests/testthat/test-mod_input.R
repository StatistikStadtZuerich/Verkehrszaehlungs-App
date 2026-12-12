test_that("server assignment works", {
  # (velo data is default, but set it explicitly for the test)
  withr::local_envvar(
    c("GOLEM_CONFIG_ACTIVE" = "velo")
  )
  testServer(
    mod_input_server,
    # Add here your module params
    args = list(),
    {
      ns <- session$ns
      session$setInputs(
        "map_feature_click" = list(
          properties = list(loc_id = list(id = "VZS_MYTH"))
        ),
        "direction" = "velo_in"
      )

      # Check returned
      res <- session$returned

      # make sure output assignment worked
      expect_identical(res$filtered_data(), filtered_data())

      # with valid inputs, this should be true
      expect_true(res$inputs_valid())
    }
  )
})

test_that("module ui works", {
  ui <- mod_input_ui(id = "test")
  golem::expect_shinytaglist(ui)
  # Check that formals have not been removed
  fmls <- formals(mod_input_ui)
  for (i in c("id")) {
    expect_true(i %in% names(fmls))
  }
})

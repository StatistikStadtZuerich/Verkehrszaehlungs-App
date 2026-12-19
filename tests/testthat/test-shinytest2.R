library(shinytest2)

# Die Karte (MapLibre) braucht WebGL und wird im Test-Browser je nach Umgebung
# nicht gerendert. Darum werden ihre Werte nicht gesnapshottet.
karten_inputs <- c("input_1-map_bbox", "input_1-map_center", "input_1-map_zoom")
karten_outputs <- c("input_1-map")

# Test
test_that("run one example with velo", {
  skip_on_ci()
  # (velo data is default, but set it explicitly for the test)
  withr::local_envvar(
    c("GOLEM_CONFIG_ACTIVE" = "velo")
  )
  app <- AppDriver$new(
    app_dir = run_app,
    name = "ex1",
    height = 1010,
    width = 880
  )
  withr::defer(app$stop())
  app$wait_for_idle()
  werte <- app$get_values()
  app$expect_values(
    input = setdiff(names(werte$input), karten_inputs),
    output = setdiff(names(werte$output), karten_outputs),
    screenshot_args = FALSE
  )
  app$set_inputs(
    "input_1-map_feature_click" = list(
      properties = list(loc_id = list(id = data_velo$loc_dir$loc_id[1]))
    ),
    allow_no_input_binding_ = TRUE,
    priority_ = "event"
  )
  app$wait_for_idle()
  app$set_inputs(`input_1-direction` = data_velo$loc_dir$dir_id[1])
  app$wait_for_idle()
  werte <- app$get_values()
  app$expect_values(
    input = setdiff(names(werte$input), karten_inputs),
    output = setdiff(names(werte$output), karten_outputs),
    screenshot_args = FALSE
  )
})

test_that("check csv downloads", {
  skip_on_ci()
  # (velo data is default, but set it explicitly for the test)
  withr::local_envvar(
    c("GOLEM_CONFIG_ACTIVE" = "velo")
  )
  app <- AppDriver$new(
    app_dir = run_app,
    name = "downloads",
    height = 1010,
    width = 880
  )
  withr::defer(app$stop())
  app$wait_for_idle()

  app$set_inputs(
    "input_1-map_feature_click" = list(
      properties = list(loc_id = list(id = data_velo$loc_dir$loc_id[2]))
    ),
    allow_no_input_binding_ = TRUE,
    priority_ = "event"
  )
  app$wait_for_idle()
  app$set_inputs(`input_1-direction` = data_velo$loc_dir$dir_id[2])
  app$wait_for_idle()
  app$expect_download("results_1-plots_1-download_tagesgang")
  app$wait_for_idle()
  app$expect_download("results_1-plots_1-download_jahre")
})

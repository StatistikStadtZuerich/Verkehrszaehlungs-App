#' get_current_dataset
#'
#' function to get the appropriate dataset based on the current golem config
#'
#' @returns list of dataframes
#'
get_current_dataset <- function() {
  switch(
    get_golem_config("dataset"),
    data_velo = data_velo,
    data_miv = data_miv,
    stop("Unknown dataset in golem config: ", get_golem_config("dataset"))
  )
}

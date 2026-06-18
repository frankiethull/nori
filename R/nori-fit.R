#' Fit Nori Tabular Foundation Model
#'
#' @param X training data
#' @param data a dataset
#' @param problem_type "regression"
#' @param ... for nori additional parameters
#'
#' @returns a nori fit
#'
#' @export
nori_fit <- \(
  X,
  y,
  problem_type = "regression",
  ...
) {
  if (problem_type == "classification") {
    cli::cli_abort("nori only supports 'regression' problems")
  } else if (problem_type == "regression") {
    reg <- .pkg_env$nori$NoriRegressor(...)

    fit <- reg$fit(
      X,
      y
    )
  }

  return(fit)
}

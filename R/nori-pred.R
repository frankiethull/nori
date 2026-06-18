#' nori predictions
#'
#' @param fit a fitted model
#' @param data a dataset
#' @param ... for passing parameters to the predict method such as type = 'quantiles'
#'
#' @returns predictions
#'
#' @export
nori_predict <- \(fit, data, ...) {
  predictions <- fit$predict(data, ...)
  return(predictions)
}

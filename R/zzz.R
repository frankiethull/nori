.pkg_env <- new.env()

.pkg_env$nori <- NULL

.onLoad <- function(...) {
  reticulate::py_require("synthefy-nori")
  .pkg_env$nori <- reticulate::import(
    "synthefy_nori",
    delay_load = TRUE
  )
}

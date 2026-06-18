
<!-- README.md is generated from README.Rmd. Please edit that file -->

# nori

This repo contains R bindings for synthefy-nori.

“Nori is a tabular foundation model for regression via in-context
learning (ICL). Given a few labeled rows as context, it predicts on new
query rows in a single forward pass, with no task-specific training or
fine-tuning. The model is trained entirely on synthetic data.” For more
information, visit the python repository.
<https://github.com/Synthefy/synthefy-nori>

<!-- badges: start -->

<!-- badges: end -->

synthefy-nori bindings for R.

## Installation

You can install the development version of nori like so:

``` r
pak::pak("frankiethull/nori")
```

## Example

This is a basic example which shows you how to solve a common problem:

``` r
library(nori)
library(rsample)

corn_data <- maize::corn_data

corn_splits <- initial_validation_split(corn_data)
train <- training(corn_splits)
validate <- validation(corn_splits)
test <- testing(corn_splits)
```

### Regression

``` r
fit_reg <- nori_fit(
  train |> dplyr::select(-height, -type),
  train$height,
  device = 'cpu'
)

preds <- nori_predict(fit_reg, test |> dplyr::select(-height, -type))
#> Mixed precision is not supported for CPU inference, so it has been automatically disabled

preds
#>  [1] 71.36691 63.61042 58.88811 66.37759 60.56095 64.39785 64.64454 61.60506
#>  [9] 59.37687 60.83533 61.25517 61.88345 60.45815 61.48694 63.61738 60.77809
#> [17] 60.40468 59.18954 65.03542 66.16640 68.55043 61.87372 70.72459 70.97694
#> [25] 62.18477 65.58117 71.25849 69.03777 70.15703 70.35489 75.09745 62.49873
#> [33] 73.91199 76.02057 74.90330 70.22687 68.35861 69.78875 72.17183 66.52024
#> [41] 71.03314 67.34065 72.32842 77.60430 77.55986 76.31596 78.42340 77.88017
#> [49] 78.41766 78.47932 77.55128 75.23475 78.49511 78.53017 79.44473 80.00174
#> [57] 77.10736 79.86418 79.29198 79.07186
```

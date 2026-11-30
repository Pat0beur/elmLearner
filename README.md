# elmLearner

An 'mlr3' Learner for the Extreme Learning Machine (ELM), a single
hidden-layer neural network, using the 'elmNNRcpp' package.

## Installation

```r
remotes::install_github("Pat0beur/elmLearner")
```

## Usage

```r
library(mlr3)
library(elmLearner)

task = tsk("iris")
learner = LearnerClassifElm$new()
learner$train(task, row_ids = 1:120)
predictions = learner$predict(task, row_ids = 121:150)
predictions
```

## Vignette

The benchmark demonstration is available as a vignette:
`vignette("benchmark")`.

## Citation

- Huang, G.-B., Zhu, Q.-Y., and Siew, C.-K. (2006). Extreme learning
  machine: theory and applications. *Neurocomputing*, 70(1-3), 489-501.
  doi:10.1016/j.neucom.2005.12.126
- Mouselimis, L. (2025). `elmNNRcpp`: The Extreme Learning Machine Algorithm.
  R package version 1.0.5. https://CRAN.R-project.org/package=elmNNRcpp

`citation("elmLearner")` gives the BibTeX entries.

## Related work

- Course project wiki: https://github.com/tdhock/2026-08-aa-grande-echelle/wiki/projets
- Wrapped package (elmNNRcpp): https://cran.r-project.org/web/packages/elmNNRcpp/

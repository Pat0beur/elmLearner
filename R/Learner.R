#' @title Extreme Learning Machine Classifier
#' @description Classification via Extreme Learning Machine (ELM).
#' @examples
#' if (requireNamespace("mlr3", quietly = TRUE)) {
#'   task = mlr3::tsk("iris")
#'   learner = elmLearner::LearnerClassifElm$new()
#'   learner$train(task, row_ids = 1:120)
#'   learner$predict(task, row_ids = 121:150)
#' }
#' @export
LearnerClassifElm = R6::R6Class(
  "LearnerClassifElm",
  inherit = mlr3::LearnerClassif,
  public = list(
    initialize = function() {
      ps = paradox::ps(
        nhid = paradox::p_int(1L, 10000L, tags = c("train", "required")),
        actfun = paradox::p_fct(
          c("sig", "sin", "radbas", "hardlim", "hardlims", "satlins",
            "tansig", "tribas", "poslin", "purelin"),
          tags = c("train", "required"))
      )
      super$initialize(
       id = "classif.elm",
        param_set = ps,
        predict_types = c("response", "prob"),
        feature_types = c("integer", "numeric", "factor"),
        properties = c("twoclass", "multiclass"),
        packages = "elmNNRcpp"
      )
      self$param_set$set_values(nhid = 10L, actfun= "sig")
    }
  ),
  private = list(
    .train = function(task) {
      pv = self$param_set$get_values(tags = "train")
      form = stats::as.formula(paste(task$target_names, "~ ."))
      self$model = elmNNRcpp::elm(form, data = task$data(),
        nhid = pv$nhid, actfun = pv$actfun)
    },
    .predict = function(task) {
      newdata = task$data(cols = task$feature_names)
      if (self$predict_type == "prob") {
        prob = stats::predict(self$model, newdata, type = "prob")
        if (is.matrix(prob)) colnames(prob) = task$class_names
        list(prob = prob)
      } else {
        list(response = factor(
          stats::predict(self$model, newdata, type = "class"),
          levels = task$class_names))
      }
    }
  )
)


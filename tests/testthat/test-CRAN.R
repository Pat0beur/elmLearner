test_that("classif.elm trains and predicts", {
  task = mlr3::tsk("iris")
  lrn = elmLearner::LearnerClassifElm$new()
  lrn$train(task, row_ids = 1:120)
  p = lrn$predict(task, row_ids = 121:150)
  expect_equal(p$row_ids, 121:150)
  expect_true(is.factor(p$response))
  expect_equal(levels(p$response), task$class_names)
})

test_that("classif.elm can predict probabilities", {
  task = mlr3::tsk("iris")
  lrn = elmLearner::LearnerClassifElm$new()
  lrn$predict_type = "prob"
  lrn$train(task, row_ids = 1:120)
  p = lrn$predict(task, row_ids = 121:150)
  expect_equal(dim(p$prob), c(30L, 3L))
})

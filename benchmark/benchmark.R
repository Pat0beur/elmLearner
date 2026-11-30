library(mlr3)
library(mlr3learners)
library(mlr3tuning)
library(elmLearner)
library(ggplot2)

tasks = list(mlr3::tsk("iris"), mlr3::tsk("sonar"))
learners = list(
  elmLearner::LearnerClassifElm$new(),
  mlr3::lrn("classif.featureless"),
  mlr3::lrn("classif.cv_glmnet"),
  mlr3tuning::auto_tuner(
    tuner = mlr3tuning::tnr("grid_search", resolution = 30),
    learner = mlr3::lrn("classif.kknn"),
    resampling = mlr3::rsmp("cv", folds = 3),
    measure = mlr3::msr("classif.ce"),
    search_space = paradox::ps(k = paradox::p_int(1, 30)),
    terminator = mlr3tuning::trm("evals", n_evals = 30)
  )
)
design = mlr3::benchmark_grid(tasks, learners, mlr3::rsmp("cv", folds = 5))
bmr = mlr3::benchmark(design)
res = bmr$score(mlr3::msr("classif.ce"))
aggr = bmr$aggregate(mlr3::msr("classif.ce"))
p = ggplot(res, aes(x = classif.ce, y = learner_id)) +
  geom_point() +
  facet_grid(task_id ~ .) +
  labs(x = "Prediction error rate", y = "Algorithm") +
  theme_bw()
ggsave("benchmark/benchmark-error.png", p, width = 6, height = 5)

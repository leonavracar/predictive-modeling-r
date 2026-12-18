# Run from the repository root with Rscript --vanilla render.R.
env <- new.env(parent = globalenv())
dir.create("docs", showWarnings = FALSE)
rmarkdown::render("predictive_modeling.Rmd", output_file = "index.html",
                  output_dir = "docs", envir = env, quiet = TRUE)
scores <- rbind(env$scores, env$one_se)
stopifnot(all(rowSums(scores[, c("TP", "TN", "FP", "FN")]) == nrow(env$test)),
          all(scores[, "TP"] + scores[, "FN"] == sum(env$truth)),
          all(scores[, "TN"] + scores[, "FP"] == sum(!env$truth)),
          all(scores[, 1:4] >= 0 & scores[, 1:4] <= 1))
classification <- data.frame(
  Model = rownames(scores),
  Rule = c(ifelse(rownames(env$scores) %in% names(env$alphas), "lambda.min", "primary"),
           rep("lambda.1se", nrow(env$one_se))),
  Cutoff = env$cutoff, scores, row.names = NULL)
regression <- rbind(data.frame(Outcome = "swiss.Education", env$sw_result$repeats),
                    data.frame(Outcome = "state.x77.Murder", env$us_result$repeats))
stopifnot(all(table(regression$Outcome, regression$Model, regression$Repeat) == 1L),
          all(regression$MAE <= regression$RMSE + 1e-12))
dir.create("results", showWarnings = FALSE)
write.csv(classification, "results/classification.csv", row.names = FALSE)
write.csv(regression, "results/regression.csv", row.names = FALSE)
message("Created docs/index.html and the score tables in results/.")

# Refresh the README figure from the same fitted models.
png("docs/errors.png", width = 1800, height = 740, res = 200, bg = "white")
env$draw_errors(env$scores)
invisible(dev.off())

stopifnot(identical(env$forecast$Year, as.numeric(1953:1972)),
          all(is.finite(env$fc_errors)), nrow(env$un) == 193L)
write.csv(env$forecast, "results/lake_forecasts.csv", row.names = FALSE)
png("docs/tree.png", width = 1800, height = 850, res = 200, bg = "white")
env$tree_plot(env$trees$pruned)
invisible(dev.off())

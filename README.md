# Predictive Modeling in R

A collection of statistical and machine learning analyses exploring
predictive modeling, feature selection, model validation and time
series forecasting across five datasets.

**[📊 View the full interactive report](https://leonavracar.github.io/predictive-modeling-r/)**

The report includes 26 figures, model diagnostics, decision tree
visualizations and reproducible R code.

## Methods

- **Regression:** Multiple linear regression, logistic regression,
  Ridge, Lasso and Elastic Net
- **Machine Learning:** Classification and regression trees,
  cost-complexity pruning
- **Model Evaluation:** Nested cross-validation, ROC curves, AUC,
  sensitivity, specificity, RMSE and MAE
- **Time Series:** Autocorrelation, autoregressive modeling (AR)
  and rolling forecasting
- **Exploratory Analysis:** Correlation analysis, variable selection,
  residual diagnostics and influential observations

## What changes when we prune a tree?

On the same 332 test observations, pruning the classification tree reduced false positives from **41 to 30**, but increased false negatives from **48 to 51**. Overall accuracy improved from 73.2% to 75.6%. Looking at the two errors separately explains where that improvement came from.

[![Pruned classification tree for diabetes status. The first split is on glucose, followed by pedigree score and BMI. Select the diagram to compare both trees.](docs/tree.png)](https://leonavracar.github.io/predictive-modeling-r/#pima-trees)

*The pruned tree fitted to 200 training observations. Each terminal node shows the predicted class, the percentage of positive cases and the number of observations in that group.*

[Compare the two trees](https://leonavracar.github.io/predictive-modeling-r/#pima-trees) · [Inspect the ROC curves](https://leonavracar.github.io/predictive-modeling-r/#receiver-operating-characteristic-curve)

<details>
<summary>Compare false positives and false negatives across all seven classifiers</summary>

![Test errors for seven classifiers at a cutoff of 0.50](docs/errors.png)

The logistic regression model with four predictors correctly classified 263 of 332 observations. Its test ROC AUC was 0.8585. At a cutoff of 0.50, sensitivity was 61.5% and specificity was 87.9%.

[View the classification results](results/classification.csv)

</details>

## Explore the five analyses

| Dataset | Question | Methods |
| --- | --- | --- |
| [UN statistics](https://leonavracar.github.io/predictive-modeling-r/#un) | How does the relationship between GDP and infant mortality change on a log scale? | Transformation, regression diagnostics |
| [Swiss provinces](https://leonavracar.github.io/predictive-modeling-r/#swiss) | How much does one influential observation change the estimates for education? | Leverage, coefficient paths, regression tree |
| [US states](https://leonavracar.github.io/predictive-modeling-r/#usa) | How does removing a predictor change the splits in a regression tree? | Variable selection, regularization, repeated cross-validation |
| [Lake Huron](https://leonavracar.github.io/predictive-modeling-r/#lake) | Does an AR(1) model improve on using the previous year’s water level? | Autocorrelation, one-year forecasts |
| [Pima diabetes](https://leonavracar.github.io/predictive-modeling-r/#classification) | Which positive cases do the classifiers miss? | Logistic regression, pruning, sensitivity, specificity, ROC AUC |

The [validation section](https://leonavracar.github.io/predictive-modeling-r/#validation) explains how we chose penalties, pruned trees and evaluated predictions. The [data and software section](https://leonavracar.github.io/predictive-modeling-r/#sources) lists dataset documentation and package versions.

## Reproduce the analysis

The datasets are included in R and the `carData` and `MASS` packages. Install R and Pandoc, or use the copy of Pandoc included with RStudio. Install the R packages once in the R console.

```r
install.packages(c("carData", "glmnet", "MASS", "rpart", "pROC", "knitr", "rmarkdown", "htmltools"))
```

From the repository root, run the following command in a terminal.

```sh
Rscript --vanilla render.R
```

The [render script](render.R) rebuilds the [self-contained HTML file](docs/index.html), refreshes the two figures in this README and exports [three CSV files](results/). For just the report, open `predictive_modeling.Rmd` in RStudio and select **Knit**.

## Related work

[Statistical Analysis in R](https://github.com/leonavracar/r-statistical-analysis) covers exploratory analysis, statistical inference and the initial regression models for these datasets. This project extends those models with regularization, decision trees and comparisons on held-out observations.

**[Leona-Valentina Vracar](https://github.com/leonavracar)**

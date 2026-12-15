# Clustered Peaks and Block Bootstrap Return Levels

A run of non-exceedances separates two peak clusters. A circular block bootstrap resamples the original series and repeats both clustering and fitting.

## Tail model

Use the largest value per cluster and subtract a fixed threshold. The fitted cluster rate is the number of clusters divided by the observation count. Model positive excesses with a generalized Pareto distribution. The scale is parameterized above the lower bound imposed by the largest observed excess. Optimize from several shape starts and handle the exponential limit explicitly. The shape search is restricted to the interval from -0.49 to 2.

A return level corresponds to one expected cluster above the level per requested number of observations. This definition only extrapolates beyond the threshold when the period times rate exceeds one. Bootstrap intervals are pointwise percentile intervals conditional on the chosen threshold. Replicates with insufficient peaks or failed fits are counted, never silently replaced.

Use equally spaced stationary data. Selecting a low threshold, too short a block or too few independent peaks can dominate sampling uncertainty. An estimate near a shape bound needs investigation.

# tailblocks-r

Estimate extreme loads by fitting a generalized Pareto tail to separated peak clusters.

A run of non-exceedances separates two peak clusters. A circular block bootstrap resamples the original series and repeats both clustering and fitting.

![Estimating rare peaks](docs/example.png)

## How uncertain is a rare-load estimate?

In a 10,000-sample exponential simulation, the estimated 500-observation return level was 6.199. The independent exponential reference was 6.215. All 30 benchmark bootstrap fits succeeded. Use more replicates for inference.

This result comes from the seeded synthetic benchmark on R 4.5.0. The chart uses a separate reproducible demonstration.

## Try it locally

Use R 4.2 or later with PNG graphics support. All computations use packages bundled with R. From the repository root, run the following commands.

```sh
R CMD INSTALL .
Rscript --vanilla examples/demo.R
Rscript --vanilla examples/figure.R
```

```r
library(tailblocks)
set.seed(7321)
loads <- rexp(1500)
model <- fit_peaks(loads, 2)
return_level(model, c(100, 500, 1000))
```

The model stores cluster indices, peak heights, scale, shape, rate and log likelihood. Return levels are numeric. The bootstrap returns pointwise 95 percent limits, estimates, draws and failure counts.

## API

- `fit_peaks(x, threshold, gap = 2)`
- `return_level(model, period)`
- `peak_bootstrap(x, threshold, period, gap = 2, block = 20, reps = 100)`

See [implementation notes](docs/design.md) for assumptions, costs and limitations. The [reference manual source](man/fit_peaks.Rd) documents each argument.

## Verification evidence

Known cluster boundaries, the zero-shape limit, a bounded negative-shape tail and positive rescaling of measurements exercise the fitted model. See [property tests](tests/properties.R).

## Reproduce the checks

```sh
bash verify.sh
```

The script builds the source archive, checks it in a temporary directory, runs the example, and executes the [benchmark](benchmarks/measure.R). Numerical checks live in [tests/invariants.R](tests/invariants.R). Timings depend on the R build, hardware and system load.

Licensed under [Apache 2.0](LICENSE).

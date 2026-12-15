\name{fit_peaks}
\alias{fit_peaks}
\alias{return_level}
\alias{peak_bootstrap}
\title{Clustered Peaks and Block Bootstrap Return Levels}
\description{Estimate extreme loads by fitting a generalized Pareto tail to separated peak clusters.}
\usage{
fit_peaks(x, threshold, gap = 2)
return_level(model, period)
peak_bootstrap(x, threshold, period, gap = 2, block = 20, reps = 100)
}
\arguments{
  \item{x}{Finite numeric vector of equally spaced measurements.}
  \item{threshold}{Scalar cutoff for strict exceedances.}
  \item{gap}{Positive integer number of quiet observations separating clusters.}
  \item{model}{A fitted peak model.}
  \item{period}{Numeric vector of return periods in observations.}
  \item{block}{Positive integer bootstrap block length up to series length.}
  \item{reps}{Integer number of bootstrap fits, at least ten.}
}
\value{The model stores cluster indices, peak heights, scale, shape, rate and log likelihood. Return levels are numeric. The bootstrap returns pointwise 95 percent limits, estimates, draws and failure counts.}
\details{A run of non-exceedances separates two peak clusters. A circular block bootstrap resamples the original series and repeats both clustering and fitting.}
\examples{
set.seed(7321)
loads <- rexp(1500)
model <- fit_peaks(loads, 2)
return_level(model, c(100, 500, 1000))
}

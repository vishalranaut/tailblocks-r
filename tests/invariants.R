library(tailblocks)
set.seed(721)
x <- as.vector(rbind(1:10, (1:10) + .5, 0, 0))
p <- fit_peaks(x, .5, 2)
stopifnot(all(p$index == seq(2, 40, 4)), p$rate == .25, p$scale > 0,
          all(1 + p$shape * (p$heights - p$threshold) / p$scale > 0))
p$shape <- 0
ref <- .5 + p$scale * log(100 * .25)
stopifnot(abs(return_level(p, 100) - ref) < 1e-9)
p$shape <- 1e-11
stopifnot(abs(return_level(p, 100) - ref) < 1e-7)
x <- rexp(4000)
p <- fit_peaks(x, 2, 1)
stopifnot(abs(p$shape) < .2, all(diff(return_level(p, c(10, 100, 1000))) > 0))
b <- peak_bootstrap(x, 2, c(100, 500), reps = 12)
stopifnot(all(dim(b$draws) == c(12, 2)), all(b$limits[1,] <= b$limits[2,]),
          inherits(try(fit_peaks(rep(0, 60), 2), silent = TRUE), "try-error"))

exponential <- list(threshold = 2, scale = 3, rate = .25, shape = 0)
periods <- c(5, 20, 1000)
expected <- 2 + 3 * log(periods / 4)
for (shape in c(0, -1e-12, 1e-12)) {
  exponential$shape <- shape
  stopifnot(max(abs(return_level(exponential, periods) - expected)) < 1e-9)
}

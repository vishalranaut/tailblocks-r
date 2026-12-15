fit_peaks <- function(x, threshold, gap = 2) {
  stopifnot(is.numeric(x), is.null(dim(x)), all(is.finite(x)),
            length(threshold) == 1, is.finite(threshold),
            length(gap) == 1, gap >= 1, gap == floor(gap), is.finite(gap))
  ids <- which(x > threshold)
  if (length(ids) < 5) stop("need at least five peaks")
  groups <- split(ids, cumsum(c(TRUE, diff(ids) > gap)))
  peaks <- unname(vapply(groups, function(i) i[which.max(x[i])], integer(1)))
  z <- x[peaks] - threshold
  if (length(z) < 5 || sd(z) == 0) stop("need five nonconstant cluster maxima")
  unit <- mean(z)
  y <- z / unit
  scale_at <- function(a) exp(a[1]) + max(0, -a[2] * max(y))
  neglog <- function(a) {
    s <- scale_at(a)
    h <- a[2]
    v <- y / s
    tail <- if (abs(h) < 1e-7) v - h * v^2 / 2 else log1p(h * v) / h
    length(y) * log(s) + (1 + h) * sum(tail)
  }
  fits <- lapply(c(-.2, 0, .3), function(h) {
    optim(c(0, h), neglog, method = "L-BFGS-B", lower = c(-16, -.49), upper = c(12, 2))
  })
  fits <- Filter(function(o) o$convergence == 0 && is.finite(o$value), fits)
  if (!length(fits)) stop("tail optimization failed")
  best <- fits[[which.min(vapply(fits, function(o) o$value, 0))]]
  list(index = peaks, heights = x[peaks], threshold = threshold, rate = length(z) / length(x),
       scale = scale_at(best$par) * unit, shape = best$par[2],
       loglik = -best$value - length(z) * log(unit))
}

return_level <- function(model, period) {
  stopifnot(is.numeric(period), length(period) > 0, all(is.finite(period)),
            all(period * model$rate > 1))
  z <- log(period * model$rate)
  h <- model$shape
  model$threshold + model$scale * if (h == 0) z else expm1(h * z) / h
}

peak_bootstrap <- function(x, threshold, period, gap = 2, block = 20, reps = 100) {
  n <- length(x)
  stopifnot(length(block) == 1, block %in% seq_len(n), length(reps) == 1,
            is.finite(reps), reps >= 10, reps == floor(reps))
  point <- return_level(fit_peaks(x, threshold, gap), period)
  draws <- matrix(NA_real_, reps, length(period))
  for (i in seq_len(reps)) {
    starts <- sample.int(n, ceiling(n / block), replace = TRUE)
    index <- as.vector(outer(seq_len(block) - 1, starts - 1, "+"))[seq_len(n)] %% n + 1
    draws[i,] <- tryCatch(return_level(fit_peaks(x[index], threshold, gap), period),
                          error = function(e) rep(NA_real_, length(period)))
  }
  failed <- sum(!complete.cases(draws))
  if (failed > reps / 2) stop("more than half the bootstrap fits failed")
  limits <- apply(draws, 2, quantile, probs = c(.025, .975), na.rm = TRUE)
  list(estimate = point, limits = limits, draws = draws, failed = failed)
}

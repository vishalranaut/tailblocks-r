library(tailblocks)
set.seed(108)

# Changing units rescales excesses and return levels.
x <- rexp(900)
a <- fit_peaks(x, 2)
b <- fit_peaks(2 * x, 4)
stopifnot(identical(a$index, b$index), abs(a$shape - b$shape) < 1e-8,
          abs(return_level(b, 200) - 2 * return_level(a, 200)) < 1e-6)
a$shape <- -.25
stopifnot(return_level(a, 1e10) < a$threshold - a$scale / a$shape,
          inherits(try(return_level(a, .5), silent = TRUE), "try-error"))

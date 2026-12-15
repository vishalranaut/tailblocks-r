library(tailblocks)
set.seed(4201)
for (n in c(2000, 10000)) {
  x <- rexp(n)
  tm <- system.time(b <- peak_bootstrap(x, 2.5, 500, block = 25, reps = 30))
  print(c(n = n, seconds = unname(tm[3]), level = b$estimate, iid_reference = log(500),
          lower = b$limits[1], upper = b$limits[2], failed = b$failed))
}

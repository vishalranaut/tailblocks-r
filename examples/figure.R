library(tailblocks)
set.seed(2607)
destination <- commandArgs(trailingOnly = TRUE)
file <- if (length(destination)) destination[1] else "docs/example.png"
png(file, width = 1440, height = 720, res = 144, bg = "#FAFBF9")
ink <- "#152E43"
teal <- "#087D77"
rust <- "#C84B27"
gold <- "#E2B040"
muted <- "#536878"
fog <- "#DDE7E8"
par(family = "sans", fg = ink, col = ink, col.lab = muted, col.axis = muted,
    mar = c(4.1, 4.8, 4.8, 1.6), las = 1, mgp = c(2.7, .65, 0), tcl = 0)
heading <- function(title, subtitle) {
  mtext(title, side = 3, line = 2.58, adj = 0, cex = 1.32, font = 2, col = ink)
  mtext(subtitle, side = 3, line = 1.06, adj = 0, cex = .91, col = muted)
}
canvas <- function(x, y, xlab, ylab, ticks = TRUE) {
  plot(x, y, type = "n", axes = FALSE, xlab = "", ylab = "")
  abline(h = axTicks(2), col = fog)
  if (ticks) axis(1)
  axis(2)
  mtext(xlab, 1, line = 2.4, cex = .94, col = muted)
  mtext(ylab, 2, line = 3.3, cex = .94, col = muted, las = 0)
}

x <- rexp(3000)
period <- 10^seq(1.5, 4, length.out = 50)
b <- peak_bootstrap(x, 2.5, period, block = 30, reps = 140)
z <- log10(period)
canvas(range(z), range(b$limits, log(period)), "Return period in observations", "Level", FALSE)
axis(1, at = seq(1.5, 4, .5), labels = c("32", "100", "316", "1,000", "3,162", "10,000"))
heading("Estimating rare peaks", "Shading spans the pointwise 95% bootstrap interval from 140 circular block resamples.")
polygon(c(z, rev(z)), c(b$limits[1,], rev(b$limits[2,])), col = "#C3E4DF", border = NA)
lines(z, b$estimate, col = teal, lwd = 2.5)
lines(z, log(period), col = rust, lwd = 2, lty = 2)
legend("topleft", c("Cluster fit", "Independent exponential reference"),
       lwd = 2, lty = c(1, 2), col = c(teal, rust), bty = "n", cex = .9)
invisible(dev.off())

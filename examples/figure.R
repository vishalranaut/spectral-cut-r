library(spectralcut)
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

t <- seq(0, pi, length.out = 55)
xy <- rbind(cbind(cos(t), sin(t)), cbind(1 - cos(t), .46 - sin(t)))
xy <- xy + matrix(rnorm(length(xy), sd = .035), ncol = 2)
g <- exp(-(as.matrix(dist(xy)) / .16)^2)
g[g < .001] <- 0
diag(g) <- 0
p <- partition_graph(g, 2)
plot(xy, type = "n", axes = FALSE, asp = 1, xlab = "", ylab = "")
heading("Two curved neighborhoods", "Node colors show the normalized spectral partition. Edges indicate local similarity.")
e <- which(upper.tri(g) & g > .15, arr.ind = TRUE)
segments(xy[e[, 1], 1], xy[e[, 1], 2], xy[e[, 2], 1], xy[e[, 2], 2], col = "#AFC1C7")
points(xy, col = "white", bg = c(teal, rust)[p$cluster], pch = 21, cex = 1.2)
invisible(dev.off())

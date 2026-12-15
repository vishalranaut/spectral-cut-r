library(spectralcut)
set.seed(4201)
for (n in c(90, 180, 360)) {
  truth <- rep(1:3, each = n / 3)
  p <- ifelse(outer(truth, truth, "=="), .55, .04)
  g <- (matrix(runif(n * n), n) < p) * upper.tri(p)
  tm <- system.time(out <- partition_graph(g + t(g), 3))
  pairs <- outer(out$cluster, out$cluster, "==")
  print(c(n = n, seconds = unname(tm[3]), agreement = mean(pairs == outer(truth, truth, "=="))))
}

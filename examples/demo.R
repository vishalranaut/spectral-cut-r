library(spectralcut)
set.seed(7321)
g <- outer(rep(1:2, each = 4), rep(1:2, each = 4), "==") * 1
diag(g) <- 0
g[4, 5] <- g[5, 4] <- 0.05
partition_graph(g, 2)

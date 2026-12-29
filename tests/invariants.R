library(spectralcut)
set.seed(721)
g <- matrix(0, 7, 7)
g[1:3, 1:3] <- g[4:6, 4:6] <- 1
diag(g) <- 0
stopifnot(partition_graph(g, 3)$ncut == 0, length(unique(partition_graph(g, 2)$cluster)) == 2)
g[3, 4] <- g[4, 3] <- .1
a <- partition_graph(g, 3)
stopifnot(identical(a, partition_graph(g, 3)), length(unique(a$cluster[1:3])) == 1,
          a$cluster[1] != a$cluster[6], abs(a$ncut - 2 * .1 / 6.1) < 1e-9)
for (k in 1:7) stopifnot(length(unique(partition_graph(g, k)$cluster)) == k)
g[1, 2] <- -1
stopifnot(inherits(try(partition_graph(g, 2), silent = TRUE), "try-error"))

isolated <- matrix(0, 4, 4)
isolated[1, 2] <- isolated[2, 1] <- 3
singles <- partition_graph(isolated, 4)
stopifnot(length(unique(singles$cluster)) == 4, singles$ncut == 2,
          all(sort(singles$conductance) == c(0, 0, 1, 1)))

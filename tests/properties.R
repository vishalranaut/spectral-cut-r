library(spectralcut)
set.seed(104)

# Uniform scaling of edge weights preserves normalized cut geometry.
g <- matrix(runif(144), 12)
g <- g + t(g)
diag(g) <- 0
for (k in c(1, 2, 4, 12)) {
  a <- partition_graph(g, k)
  b <- partition_graph(2 * g, k)
  stopifnot(abs(a$ncut - b$ncut) < 1e-8, all(a$conductance >= 0),
            all(a$conductance <= 1 + 1e-9), length(unique(a$cluster)) == k)
}
stopifnot(partition_graph(matrix(0, 1, 1), 1)$ncut == 0)

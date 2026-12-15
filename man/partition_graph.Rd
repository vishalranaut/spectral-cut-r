\name{partition_graph}
\alias{partition_graph}
\title{Deterministic Normalized Cuts on Weighted Graphs}
\description{Partition a weighted graph and diagnose weak connections with per-group conductance.}
\usage{
partition_graph(graph, k, iterations = 80)
}
\arguments{
  \item{graph}{Symmetric nonnegative numeric adjacency matrix with a zero diagonal.}
  \item{k}{Positive integer number of groups up to the vertex count.}
  \item{iterations}{Positive integer limit on the number of Lloyd steps.}
}
\value{The cluster vector, component membership, conductance of each cluster and sum of normalized outgoing edge weights.}
\details{Connected components get independent budgets so that isolated vertices cannot disappear in a global eigenspace.}
\examples{
set.seed(7321)
g <- outer(rep(1:2, each = 4), rep(1:2, each = 4), "==") * 1
diag(g) <- 0
g[4,5] <- g[5,4] <- 0.05
partition_graph(g, 2)
}

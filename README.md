# spectral-cut-r

Partition a weighted graph and diagnose weak connections with per-group conductance.

Connected components get independent budgets so that isolated vertices cannot disappear in a global eigenspace.

![Two curved neighborhoods](docs/example.png)

## Can a graph recover groups that curve around each other?

On synthetic graphs with 90, 180 and 360 nodes, all pairs agreed with their planted same-group or different-group label. The simulated communities were intentionally well separated.

This result comes from the seeded synthetic benchmark on R 4.5.0. The chart uses a separate reproducible demonstration.

## Try it locally

Use R 4.2 or later with PNG graphics support. All computations use packages bundled with R. From the repository root, run the following commands.

```sh
R CMD INSTALL .
Rscript --vanilla examples/demo.R
Rscript --vanilla examples/figure.R
```

```r
library(spectralcut)
set.seed(7321)
g <- outer(rep(1:2, each = 4), rep(1:2, each = 4), "==") * 1
diag(g) <- 0
g[4,5] <- g[5,4] <- 0.05
partition_graph(g, 2)
```

The cluster vector, component membership, conductance of each cluster and sum of normalized outgoing edge weights.

## API

- `partition_graph(graph, k, iterations = 80)`

See [implementation notes](docs/design.md) for assumptions, costs and limitations. The [reference manual source](man/partition_graph.Rd) documents each argument.

## Verification evidence

A six-node block graph with one weak bridge has a known normalized cut. Additional cases include isolated vertices, more components than groups, and invariance under uniform edge scaling. See [property tests](tests/properties.R).

## Reproduce the checks

```sh
bash verify.sh
```

The script builds the source archive, checks it in a temporary directory, runs the example, and executes the [benchmark](benchmarks/measure.R). Numerical checks live in [tests/invariants.R](tests/invariants.R). Timings depend on the R build, hardware and system load.

Licensed under [Apache 2.0](LICENSE).

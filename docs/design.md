# Deterministic Normalized Cuts on Weighted Graphs

Connected components get independent budgets so that isolated vertices cannot disappear in a global eigenspace.

## Partitioning policy

Find components by breadth-first expansion. If the requested number of groups is smaller than the component count, merge whole components into the smallest bins. Otherwise allocate additional groups greedily by vertices per group.

For a connected block use leading eigenvectors of the degree-normalized adjacency matrix, normalize their rows, then run Lloyd iterations from farthest-first seeds. A missing label is repaired by splitting a high-residual point off a nonsingleton cluster. For each group the diagnostic divides crossing weight by the smaller side volume, assigning zero to zero-volume cuts.

Dense eigenanalysis uses cubic time and quadratic memory in the largest connected component. Ties follow vertex order. Nearly repeated eigenvalues may give different partitions on different numerical libraries. This procedure does not guarantee a global minimum cut.

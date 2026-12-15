.components <- function(g) {
  labels <- integer(nrow(g))
  label <- 0L
  for (i in seq_len(nrow(g))) {
    if (labels[i]) next
    label <- label + 1L
    frontier <- i
    while (length(frontier)) {
      labels[frontier] <- label
      frontier <- which(labels == 0 & colSums(g[frontier,, drop = FALSE]) > 0)
    }
  }
  labels
}

.split_block <- function(g, k, iterations) {
  n <- nrow(g)
  if (k == 1) return(rep(1L, n))
  if (k == n) return(seq_len(n))
  d <- sqrt(rowSums(g))
  u <- eigen(g / outer(d, d), symmetric = TRUE)$vectors[, seq_len(k), drop = FALSE]
  u <- u / sqrt(rowSums(u^2))
  distance <- function(v) rowSums(sweep(u, 2, v, "-")^2)
  seeds <- 1L
  near <- distance(u[1,])
  while (length(seeds) < k) {
    near[seeds] <- -Inf
    j <- which.max(near)
    seeds <- c(seeds, j)
    near <- pmin(near, distance(u[j,]))
  }
  centers <- u[seeds,, drop = FALSE]
  label <- integer(n)
  for (i in seq_len(iterations)) {
    ds <- vapply(seq_len(k), function(j) distance(centers[j,]), numeric(n))
    z <- max.col(-ds, ties.method = "first")
    for (j in setdiff(seq_len(k), z)) {
      choices <- which(tabulate(z, k)[z] > 1)
      errors <- ds[cbind(choices, z[choices])]
      z[choices[which.max(errors)]] <- j
    }
    if (identical(z, label)) break
    label <- z
    centers <- rowsum(u, z) / tabulate(z, k)
  }
  label
}

partition_graph <- function(graph, k, iterations = 80) {
  stopifnot(is.matrix(graph), is.numeric(graph), nrow(graph) == ncol(graph),
            all(is.finite(graph)), all(graph >= 0), all(graph == t(graph)),
            all(diag(graph) == 0), length(k) == 1, k %in% seq_len(nrow(graph)),
            length(iterations) == 1, iterations >= 1, is.finite(iterations),
            iterations == floor(iterations))
  cc <- .components(graph)
  sizes <- tabulate(cc)
  labels <- integer(length(cc))
  if (k < length(sizes)) {
    load <- numeric(k)
    for (i in order(sizes, decreasing = TRUE)) {
      j <- which.min(load)
      labels[cc == i] <- j
      load[j] <- load[j] + sizes[i]
    }
  } else {
    allocation <- rep(1L, length(sizes))
    while (sum(allocation) < k) {
      i <- which.max(ifelse(sizes > allocation, sizes / allocation, -Inf))
      allocation[i] <- allocation[i] + 1L
    }
    for (i in seq_along(sizes)) {
      v <- which(cc == i)
      labels[v] <- max(labels) + .split_block(graph[v, v, drop = FALSE], allocation[i], iterations)
    }
  }
  volume <- rowSums(graph)
  score <- vapply(seq_len(k), function(j) {
    a <- labels == j
    cut <- sum(graph[a, !a, drop = FALSE])
    vol <- sum(volume[a])
    small <- min(vol, sum(volume[!a]))
    c(if (small > 0) cut / small else 0, if (vol > 0) cut / vol else 0)
  }, numeric(2))
  list(cluster = labels, component = cc, conductance = score[1,], ncut = sum(score[2,]))
}

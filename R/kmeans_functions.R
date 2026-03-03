#' Calculate K-Means Clusters
#'
#' This function takes a dataset and calculates K-means clusters.
#' It acts as a wrapper around the base R kmeans function.
#'
#' @param data A numeric matrix or data frame containing the variables to cluster.
#' @param centers The number of clusters (k) you want to create.
#'
#' @return A standard kmeans object containing the cluster assignments and centers.
#' @export
compute_kmeans <- function(data, centers) {
  kmeans(data, centers)
}

#' Plot K-Means Clustering Results
#'
#' Creates a scatter plot of your data, colored by the K-means cluster assignments.
#' It also marks the center of each cluster with a large cross.
#'
#' @param data The original numeric matrix or data frame used for clustering.
#' @param kmeans_obj The kmeans object returned by the compute_kmeans function.
#'
#' @return A base R scatter plot.
#' @export
plot_kmeans <- function(data, kmeans_obj) {
  # Set up a readable color palette
  palette(c("red", "blue", "green", "purple",
            "orange", "yellow", "brown", "pink", "gray"))

  # Adjust margins and plot the clustered data
  par(mar = c(5.1, 4.1, 0, 1))
  plot(data,
       col = kmeans_obj$cluster,
       pch = 20, cex = 3)

  # Add the cluster centers
  points(kmeans_obj$centers, pch = 4, cex = 4, lwd = 4)
}

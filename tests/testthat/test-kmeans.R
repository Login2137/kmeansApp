test_that("compute_kmeans returns a valid object", {
  # Test with a small part of the iris data
  test_data <- iris[, 1:2]
  result <- compute_kmeans(test_data, 3)

  # Check if it actually produced a kmeans object
  expect_s3_class(result, "kmeans")

  # Check if it created 3 clusters as requested
  expect_equal(nrow(result$centers), 3)
})

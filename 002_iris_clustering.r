data(iris)
head(iris)

str(iris)

summary(iris)

iris_data <- iris[, -5]

head(iris_data)

iris_scaled <- scale(iris_data)

head(iris_scaled)

set.seed(123)
res <- kmeans(iris_scaled, 3)

head(iris_scaled[,1:2])

print(res$cluster)

# Step 1: Plot data points
plot(
  x=iris_scaled[,1:2],
  col = res$cluster,
  pch = 19,
  main = "K-Means Clustering with Centroids",
)

# Step 2: Add cluster centroids
points(
  res$centers[,1:2],
  col = 1:3,
  pch = 8,
  cex = 2
)

table(iris$Species, res$cluster)
install.packages("fpc")
library(fpc)
data(iris)
head(iris)

# Sampling
idx <- sample(1:nrow(iris), 40)
irisSample <- iris[idx,]

# Separate features and labels
iris_data <- irisSample[, -5]

# Scaling
iris_scaled <- scale(iris_data)

# Distance matrix
dist_matrix <- dist(iris_scaled, method = "euclidean")

# Hierarchical clustering
res <- hclust(dist_matrix, method = "complete")

# Plot dendrogram
plot(res, hang = -5, labels = irisSample$Species, main="Hierarchical Clustering")
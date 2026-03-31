data(iris) # load iris dataset
head(iris) # display the first 6 columns

iris_data <- iris[, -5] # deleting the Species column for clustering

head(iris_data)

iris_scaled <- scale(iris_data) # StandartScaling
head(iris_scaled)

set.seed(123)
res <- kmeans(x=iris_scaled, centers=3, nstart=25)

print(res)

plot(x=iris_scaled[,1:2], col=res$cluster, pch=19, main="Iris Dataset Clustering")
points(res$centers[,1:2], col=1:3, pch="*",cex=3)

table(iris$Species, res$cluster)
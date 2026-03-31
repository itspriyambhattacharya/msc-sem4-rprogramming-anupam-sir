data(faithful)
head(faithful)

set.seed(42)
fs <- scale(faithful)
head(fs)

res <- kmeans(x=fs, centers=2)

print(res)

plot(x=fs[,1:2], col=res$cluster, pch=19, main="Fathful Dataset")

points(res$centers[, 1:2], col=1:3, pch=8, cex=2)

print(res$cluster)

print(res$centers)
install.packages("e1071")
library(e1071)
data(iris)
head(iris)

isam <- sample(1:nrow(iris), size = 0.7*nrow(iris))

train <- iris[isam,]
test <- iris[-isam, ]
set.seed(123)

model <- naiveBayes(Species~Sepal.Length+Sepal.Width+Petal.Length+Petal.Width, data = train)

print(model)

pred <- predict(model, test)

table(pred, test$Species)
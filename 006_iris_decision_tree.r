# install packages

install.packages("party")
install.packages("sandwich")

# load packages

library(party)
library(sandwich)

# load dataset

data(iris)
set.seed(123)

# sampling

idx <- sample(1:nrow(iris), size=0.8*nrow(iris))

train<- iris[idx,]
test <- iris[-idx,]

# build decision tree using ctree

model <- ctree(Species~Sepal.Length+Sepal.Width+Petal.Length+PetalWidth, data=train)

# visualization

plot(model)

pred<- predict(model, test)

print(pred)
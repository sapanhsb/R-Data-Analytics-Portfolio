# Day 2: R basics, vectors and reading CSV files
# Author: Sapan Gupta

age <- 35
name <- "Sapan"
passed <- TRUE

age
name
passed
class(age)
class(name)
class(passed)

Temperature <- 28.6
class(Temperature)

#creating vectors with c()
scores <- c(78, 85, 92, 67, 88)
subjects <- c("Maths", "Stats", "R", "Excel", "Python")

#checking length and values
length(scores)
scores[1]
scores[2:4]
scores[-1]

#quick calculations
sum(scores)
mean(scores)
max(scores)
min(scores)

#operations apply to every element
scores+5
scores/100

#Logical tests
scores>80
scores[scores>80] #only values above 80

#sequences and repeats
seq(1,10, by=2)
rep("A",3)
rep('s',4)

#named vector
names(scores)<-subjects
scores["R"]

iris_data<-read.csv("data/iris.csv")
head(iris_data)
str(iris_data)
dim(iris_data)
names(iris_data)
summary(iris_data)

iris_data$SepalLengthCm
mean(iris_data$SepalLengthCm)
table(iris_data$Species)

bc_data<-read.csv("data/breast_cancer.csv")
head(bc_data)
str(bc_data)
names(bc_data)

table(bc_data$diagnosis)

table(iris_data$Species)# 50 flowers in each species
mean(iris_data$PetalLengthCm)#3.758667
iris_data[iris_data$SepalWidthCm>3.5, ]#rows where sepallength is greater than 3.5
table(bc_data$diagnosis)

# Day 3: Data Frames, dplyr and ggplot2
#Author: Sapan Gupta

library(dplyr)
library(ggplot2)

iris_data <- read.csv("data/iris.csv")
iris_clean <- iris_data |> 
  select(-Id)

str(iris_clean)

iris_clean |>
  select(Species, PetalLengthCm)

iris_clean |>
  filter(SepalWidthCm > 3.5)

iris_clean |>
  filter(Species == "setosa", PetalLengthCm < 1.5)

iris_clean |>
  mutate(PetalArea = PetalLengthCm*PetalWidthCm) |>
  head()

iris_clean |>
  arrange(desc(SepalLengthCm)) |>
  head(5)

iris_clean |>
  group_by(Species) |>
  summarise(
    count = n(),
    mean_petal_length = mean(PetalLengthCm),
    mean_sepal_width = mean(SepalWidthCm))
    
ggplot(iris_clean, aes(x = SepalLengthCm))+
  geom_histogram(bins = 15, fill = "steelblue", colour = "white")+
  labs(title = "Distribution of Sepal Length", 
       x = "Sepal Length (cm)",
       y = "number of flowers")

ggplot(iris_clean, aes(x = Species, y = PetalLengthCm, fill = Species))+
  geom_boxplot() +
  labs(title = "Petal Length by Species",
       x = "Species",
       y = "Petal Length (cm)")+
  theme(legend.position = "none")

ggplot(iris_clean, aes(x = PetalLengthCm, y = PetalWidthCm, colour = Species))+
  geom_point(size = 2)+
  labs(title = "Petal Length vs Petal Width")

ggsave("outputs/petal_scatter.png", width = 7, height =5)

#Practice Tasks
iris_clean |>
  filter(PetalWidthCm > 1.5)

iris_clean |>
  group_by(Species) |>
  summarise(
    max_sep_len = max(SepalLengthCm)
  )

iris_clean |>
  mutate(SepalRatio = SepalLengthCm/SepalWidthCm) |>
  head(6)

bc_data <- read.csv("data/breast_cancer.csv")

ggplot(bc_data, aes(x = radius_mean))+
  geom_histogram(bins=20, fill = "steelblue", colour = 
                   "white")
ggplot(iris_clean, aes(SepalWidthCm, Species))+
  geom_boxplot()

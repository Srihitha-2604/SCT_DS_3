download.file(
  "https://archive.ics.uci.edu/ml/machine-learning-databases/00222/bank.zip",
  destfile = "bank.zip",
  mode = "wb"
)

unzip("bank.zip")
bank.csv
data <- read.csv("bank.csv", sep = ";")
head(data)
# Install required packages
install.packages("rpart")
install.packages("rpart.plot")
install.packages("dplyr")

library(rpart)
library(rpart.plot)
library(dplyr)

# ---------------------------------------------------------
# Step 1: Load Dataset
# Download the dataset from UCI:
# https://archive.ics.uci.edu/ml/machine-learning-databases/00222/bank.csv
# ---------------------------------------------------------

data <- read.csv("bank.csv", sep = ";")

# View dataset
head(data)
str(data)

# ---------------------------------------------------------
# Step 2: Convert target variable ('y') to factor
# ---------------------------------------------------------

data$y <- as.factor(data$y)

# ---------------------------------------------------------
# Step 3: Split into train/test sets
# ---------------------------------------------------------

set.seed(123)

sample_index <- sample(1:nrow(data), 0.7 * nrow(data))

train_data <- data[sample_index, ]
test_data  <- data[-sample_index, ]

# ---------------------------------------------------------
# Step 4: Build Decision Tree Model
# ---------------------------------------------------------

dt_model <- rpart(y ~ ., data = train_data, method = "class")

# View the tree
rpart.plot(dt_model, cex = 0.7)

# ---------------------------------------------------------
# Step 5: Predict on Test Data
# ---------------------------------------------------------

pred <- predict(dt_model, test_data, type = "class")

# ---------------------------------------------------------
# Step 6: Model Accuracy
# ---------------------------------------------------------

accuracy <- mean(pred == test_data$y)
print(paste("Accuracy:", round(accuracy * 100, 2), "%"))

# Confusion Matrix
table(Predicted = pred, Actual = test_data$y)

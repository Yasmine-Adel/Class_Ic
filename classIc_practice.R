cholesterol <- 230

if (cholesterol > 240) {
  print("High cholesterol")
}


  Systolic_bp <- 130

if (cholesterol <120) {
  print("Blood Pressure is normal")
} else {print("Blood Pressure is high")}

patient_info<-read.csv(file.choose())

patient_info1<-patient_info
str(patient_info1)
patient_info1
factor_cols <- c("gender", "smoker","diagnosis")
for (col in factor_cols) {
  patient_info1[[col]] <- as.factor(patient_info1[[col]])  
}

meta_data <- read.csv(file.choose())
meta_data

meta_data1<-meta_data
str(meta_data1)
meta_data1
factor_cols2 <- c("height", "gender")
for (col in factor_cols2) {
  meta_data1[[col]] <- as.factor(meta_data1[[col]])
}

binary_cols <- c("smoker") 
for (col in binary_cols) {
  patient_info1[[col]] <- ifelse(patient_info1[[col]] == "Yes", 1, 0)
}

str(patient_info)
str(patient_info1)


factor_cols2 <- c("gender", "height")

for (col in factor_cols2) {
  meta_data1[[col]] <- as.numeric(as.factor(meta_data1[[col]]))
}
str(meta_data)
str(meta_data1)

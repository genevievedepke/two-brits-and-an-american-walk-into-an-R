#  DATA CLEANING

#loading in the data
library("openxlsx")
library("dplyr")

# importing data from working directory
regionZ <- read.xlsx("TEAM-DATA.xlsx") # this is the data we heard from Simon
regionA <- read.xlsx("A.xlsx")
regionB <- read.xlsx("B.xlsx")
regionP <- read.xlsx("P.xlsx")
regionSE <- read.xlsx("SouthEast.xlsx")



# modifying the data so that columns are the same names

# adding in a column for region Z data 
regionZ$Region <- "Z"

# renaming region Z columns to be same as other regions
regionZ$PH <- regionZ$Physical.health.issue
regionZ$MH <-regionZ$Mental.health.issue


#have to change names of columns for SE
regionSE$PH <- regionSE$Phusical
regionSE$MH <- regionSE$Mental

# including only columns in common and of interest
regionZ <- regionZ[,c("Age" ,"PH" ,"MH", "Belief", "Region")]
regionA <- regionA[,c("Age" ,"PH" ,"MH", "Belief", "Region")]
regionB <- regionB[,c("Age" ,"PH" ,"MH", "Belief", "Region")]
regionP <- regionP[,c("Age" ,"PH" ,"MH", "Belief", "Region")]
regionSE <- regionSE[,c("Age" ,"PH" ,"MH", "Belief", "Region")]



## making all the variables the same type 


# region Z
regionZ$PH[regionZ$PH == "yes sometimes"] <- 1
regionZ$PH[regionZ$PH == "yes often"] <- 1
regionZ$PH[regionZ$PH == "Yes often"] <- 1
regionZ$PH <- as.factor(regionZ$PH)
regionZ$MH <- as.factor(regionZ$MH)
str(regionZ) # checking to see that the structures are okay to combine later on using rbind



# region A
str(regionA)
regionA$PH[regionA$PH == "N"] <- 0
regionA$PH[regionA$PH == "Y"] <- 1
regionA$PH <- as.factor(regionA$PH)

regionA$MH[regionA$MH == "N"] <- 0
regionA$MH[regionA$MH == "Y"] <- 1
regionA$MH <- as.factor(regionA$MH)

regionA$Belief[regionA$Belief == "N"] <- 0
regionA$Belief[regionA$Belief == "Y"] <- 1
regionA$Belief <- as.numeric(regionA$Belief)


str(regionA)

# region B
regionB$PH[regionB$PH == "N"] <- 0
regionB$PH[regionB$PH == "Y"] <- 1
regionB$PH <- as.factor(regionB$PH)

regionB$MH[regionB$MH == "N"] <- 0
regionB$MH[regionB$MH == "Y"] <- 1
regionB$MH <- as.factor(regionB$MH)

regionB$Belief[regionB$Belief == "N"] <- 0
regionB$Belief[regionB$Belief == "Y"] <- 1
regionB$Belief <- as.numeric(regionB$Belief)

str(regionB)


#REGION P

regionP$PH[regionP$PH == "No"] <- 0
regionP$PH[regionP$PH == "Yes"] <- 1
regionP$PH <- as.factor(regionP$PH)

regionP$MH[regionP$MH == "N"] <- 0
regionP$MH[regionP$MH == "Y"] <- 1
regionP$MH <- as.factor(regionP$MH)

regionP$Belief[regionP$Belief == "N"] <- 0
regionP$Belief[regionP$Belief == "Y"] <- 1
regionP$Belief <- as.numeric(regionP$Belief)

str(regionP)


#REGION SE

regionSE$PH[regionSE$PH == "NO"] <- 0
regionSE$PH[regionSE$PH == "YES"] <- 1
regionSE$PH <- as.factor(regionSE$PH)

regionSE$MH[regionSE$MH == "N"] <- 0
regionSE$MH[regionSE$MH == "Y"] <- 1
regionSE$MH <- as.factor(regionSE$MH)

regionSE$Belief[regionSE$Belief == "N"] <- 0
regionSE$Belief[regionSE$Belief == "Y"] <- 1
regionSE$Belief <- as.numeric(regionSE$Belief)

str(regionSE)



# BINDING THE DATASETS TOGETHER
data_full <- bind_rows(regionA, regionB, regionP, regionSE, regionZ)

# checking to make sure all the rows are in the final dataset
nrow(regionA) + nrow(regionB) + nrow(regionP) + nrow(regionSE) + nrow(regionZ) # expected number of rows
nrow(data_full) # actual number of rows

# checking the NAs
summary(data_full) # still two NAs, will have to decide how to use them when deciding analysis (can use na.omit or na.rm + TRUE)
write.csv(data_full, "data_full.csv") #export the data to csv file which will be used in the analysis file










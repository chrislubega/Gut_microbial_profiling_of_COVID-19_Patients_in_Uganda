
library(tidyr)
library(dplyr)

setwd("D:/3-CL6/4-Masters/Thesis/Analysis/Kraken_reports") 


file_list <- list.files(pattern = "\\.txt$")

process_file <- function(file_name) {
  # Check if the file is empty
  if (file.info(file_name)$size == 0) {
    warning(paste("Skipping empty file:", file_name))
    return(NULL)
  }
  
  data <- read.delim(file_name, header = FALSE, stringsAsFactors = FALSE)
  
  # Check if the file has expected columns
  if (ncol(data) != 6) {
    warning(paste("File doesn't have expected columns:", file_name))
    return(NULL)
  }
  
  # Set column names for clarity
  colnames(data) <- c("Percentage", "TotalReads", "AssignedReads", "Rank", "TaxID", "TaxName")
  
  # Filter for species data
  data <- data %>% filter(Rank == "G") %>% select(TaxName, TotalReads)
  
  # Convert to wide format
  wide_data <- spread(data, TaxName, TotalReads, fill = 0)
  
  
  return(wide_data)
}

# Process all files
list_of_dataframes <- lapply(file_list, process_file)

# Filter out NULLs (which might be produced by empty files or files with wrong columns)
list_of_dataframes <- Filter(Negate(is.null), list_of_dataframes)

# Bind them all together by rows
final_matrix <- dplyr::bind_rows(list_of_dataframes)
final_matrix[is.na(final_matrix)] <- 0


# Remove the SampleID column so it doesn't get duplicated in the exported file
final_matrix$SampleID <- NULL


# Export the final_matrix to a CSV file
output_file <- "combined_data3.csv"
write.csv(final_matrix, output_file, row.names = T)







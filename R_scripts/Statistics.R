library(vegan)
library(phyloseq)
library(dplyr)

OTUtable <- OTUtable %>%
  group_by_at(1) %>%
  summarise_all(mean) %>%
  as.data.frame()
OTUtable<- as.data.frame(OTUtable)
rownames(OTUtable) <- OTUtable[, 1]
OTUtable <- OTUtable[, -1]
OTUtable[] <- lapply(OTUtable, as.integer)


data_matrix <- as.data.frame(metadata)
rownames(data_matrix) <- data_matrix[, 1]
data_matrix <- data_matrix[, -1]

OTU = otu_table(OTUtable, taxa_are_rows = TRUE)
sample_data_obj = sample_data(data_matrix)
physeq = phyloseq(OTU, sample_data_obj)



shannon_div <- estimate_richness(physeq, measures="Shannon")
merged_data <- merge(shannon_div, data_matrix, by="row.names")
names(merged_data)[1] <- "SampleID"

# Wilcoxon rank-sum test (Mann-Whitney U test) 
result <- wilcox.test(Shannon ~ Severity, data = merged_data)  
print(result)

bray_dist <- distance(physeq, method="bray")

# Non-parametric permutational multivariate analysis of variance (Adonis test)
result_adonis <- adonis2(bray_dist ~ Severity, data = data_matrix, permutations = 999)
print(result_adonis)

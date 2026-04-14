library(dplyr)
library(phyloseq)
library(ggplot2)
library(vegan)
library(gridGraphics) 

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

abundant_taxa <- names(taxa_sums(physeq)[taxa_sums(physeq) > 10])
frequent_taxa <- names(which(rowSums(otu_table(physeq) > 0) >= 5))
taxa_to_keep <- intersect(abundant_taxa, frequent_taxa)
ps <- prune_taxa(taxa_to_keep, physeq)

tiff("S1.tiff", width = 6, height = 4, units = "in", res = 300, compression = "lzw")
x <- plot_richness(ps, x= "Severity", measures= "Shannon", color = "Comorbidities")+
geom_boxplot(aes(fill = Comorbidities), alpha = 0.5)+
    theme_minimal()+
  theme(axis.text.x = element_text(face = "bold", size = 12))+
  theme(axis.text.y = element_text(face = "bold", size = 12))
grid.draw(x)
dev.off()


distance_matrix = distance(ps, method="bray")

# PCoA
ordination = ordinate(ps, method="PCoA", distance=distance_matrix)

# Plotting
tiff("S2.tiff", width = 6, height = 4, units = "in", res = 300, compression = "lzw")
y <-  plot_ordination(ps, ordination, color="Comorbidities")+ 
  geom_point(size=3) + theme_minimal()+
  theme(axis.text.x = element_text(face = "bold", size = 12))+
  theme(axis.text.y = element_text(face = "bold", size = 12))

grid.draw(y)
dev.off()






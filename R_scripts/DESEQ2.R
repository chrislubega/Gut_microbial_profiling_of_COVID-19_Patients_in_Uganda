library(DESeq2)
dds <- DESeqDataSetFromMatrix(countData = OTUtable, colData = data_matrix, design = ~ Severity)
dds <- DESeq(dds)
res <- results(dds)
res_ordered <- res[order(res$pvalue), ]
head(res_ordered)

alpha <- 0.05
res_adj <- res
res_adj$pvalue <- p.adjust(res$pvalue, method = "BH")  # Using Benjamini-Hochberg procedure
sig_otus <- subset(res_adj, pvalue < alpha)

sig_otus1 <- as.data.frame(sig_otus)
write.csv(sig_otus1, "DE.csv")

tiff("Figure4.tiff", width=6, height=4, units="in", res=300, compression="lzw")

plotMA(dds, main="", ylim=c(-5,5))

dev.off()

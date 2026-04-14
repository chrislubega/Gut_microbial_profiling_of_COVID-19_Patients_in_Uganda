library(ggplot2)
library(gridGraphics) 

tiff("Fig2.tiff", width = 6, height = 4, units = "in", res = 300, compression = "lzw")

p <- ggplot(combined, aes(x = Severity, y = Perc, fill = Species)) +
  geom_bar(stat = "identity") +
  labs(title = "",
       x = "Severity",
       y = "Relative abundance of species (%)",
       fill = "Species") +
  theme_minimal()+
  theme(
    axis.text.x = element_text(face = "bold", size = 10, hjust = 0.5), 
    axis.text.y = element_text(face = "bold", size = 11),
    legend.text = element_text(face = "italic")) +
  scale_fill_brewer(palette = "Set3", direction = -1)

grid.draw(p)
dev.off()
library(ggplot2)
library(gridGraphics) 

tiff("Fig3.tiff", width = 6, height = 4, units = "in", res = 300, compression = "lzw")

x <- ggplot(pathogenic,aes(Organism, Abundance, fill = Severity))+
  geom_bar( stat= "identity", position = position_dodge(0.9))+
  labs(title =            "",
       y= "Mean number of reads", x= "Species")+
  theme_minimal()+ 
 theme(
axis.text.x = element_text(face = "bold", size = 10, hjust = 0.5),
axis.text.y = element_text(size = 10, face = "italic")) +
  coord_flip()
grid.draw(x)
dev.off()
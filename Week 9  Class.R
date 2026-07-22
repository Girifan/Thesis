remove(list = ls())
graphics.off()

library(openxlsx)
library(scales)
library(ggplot2)

df <- read.xlsx("datafileDiet.xlsx")

df$difference <- df$Before - df$After

pBoxplot <- ggplot(df, aes(x = "", y = difference)) +
  geom_boxplot()

plot(pBoxplot)

t.test(df$Before, df$After, paired = TRUE, alternative = "greater")

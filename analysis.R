library(strucchange)
library(ggplot2)
library(ggtext)

# ------------------------------------------------------------------------------
# Test Estimates (Naive SEs)
# ------------------------------------------------------------------------------

df <- read.csv("sp500.csv")

bp <- breakpoints(value_1usd ~ year, data = df)

summary(bp)

confint(bp)

df$year[bp$breakpoints]

# ------------------------------------------------------------------------------
# Visualization
# ------------------------------------------------------------------------------

emoji <- "https://twemoji.maxcdn.com/v/latest/72x72/1f914.png"

break_labels <- c(
  paste0("<b>1995</b><br><img src='", 
         emoji,
         "' width='20'/>"),
  "<b>2007</b><br>Financial<br>Crisis",
  "<b>2016</b><br>Donald<br>Trump"
)

annot_df <- data.frame(
  year = break_years,
  label = break_labels,
  y = c(40, 80, 260)  
)

ggplot(df, aes(x = year, y = value_1usd)) +
  geom_line(color = "steelblue", linewidth = 1.2) +
  geom_vline(xintercept = break_years,
             linetype = "dashed", color = "black", linewidth = 0.7) +
  geom_richtext(data = annot_df,
                aes(x = year, y = y, label = label),
                color = "black",
                fill = NA, 
                label.color = NA, 
                size = 4,
                vjust = .4,
                hjust = 1.1) +
  labs(
    title = "Trend Inflection Points in S&P 500",
    subtitle = "Bai–Perron Breakpoints",
    x = NULL,
    y = "Value of $1 invested in 1970",
    caption = "Source: Wikipedia\nVisualization by: @alfredo-hs"
  ) +
  theme_classic(base_size = 13) +
  theme(
    plot.title = element_text(face = "bold"),
    panel.grid.minor = element_blank(),
    plot.caption = element_text(
      hjust = 0,            
      vjust = 0,            
      size = 7,
      face = "italic",
      colour = "grey40"
    ),
    plot.caption.position = "plot"
  )

ggsave("sp500.png",
       width = 20,
       height = 10,
       unit = "cm")

# ------------------------------------------------------------------------------
# Robustness Tests
# ------------------------------------------------------------------------------

library(sandwich)
library(lmtest)

m <- lm(value_1usd ~ year, data = df)
bgtest(m, order = 5)   
bptest(m)              
coeftest(m, vcov. = vcovHAC(m))  

df$lv <- log(df$value_1usd)
logbp <- breakpoints(lv ~ year, data = df)  
summary(logbp)
confint(logbp)
df$year[logbp$breakpoints]
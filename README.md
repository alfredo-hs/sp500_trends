# S&P 500 Breakpoints

Detects Bai–Perron structural breaks in the **value of $1 invested (1970 base)** for the S&P 500 and saves a figure with vertical lines and HTML-annotated labels. Run with naive SEs, robustness tests at the end. 

![Output figure](sp500.png)

## Files
- `sp500.csv` — columns: `year`, `value_1usd`
- `analysis.R` — analysis and plotting script
- `sp500.png` — saved output figure

## Requirements

R packages:
- `strucchange`
- `ggplot2`
- `ggtext`

Install:
    
    install.packages(c("strucchange", "ggplot2", "ggtext"))

## Output

- `sp500.png` — time series with three Bai–Perron breakpoints marked by dashed lines
- Labels use `geom_richtext()`; the 🤔 icon is inserted via an `<img>` tag (Twemoji PNG)

## Customize

- Edit labels in `break_labels`
- Replace the emoji PNG URL to change the icon
- Adjust label heights in `annot_df$y`
- Tweak line style in `geom_vline()`
- Run with LOG breaks

## Data Source(s)

[Wikipedia’s S&P 500](https://en.wikipedia.org/wiki/S%26P_500) “Value of $1 invested” table (exported to `sp500.csv`).
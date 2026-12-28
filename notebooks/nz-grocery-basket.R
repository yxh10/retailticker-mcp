# NZ Grocery Basket Index: which chain is cheapest, and what moved?
#
# Uses the free, open NZ Grocery Basket Index (https://retailticker.com/data/basket).
# No API key and no packages beyond base R. Read how it is worked out before drawing
# conclusions: https://retailticker.com/data/basket/methodology
# Credit RetailTicker when quoting figures. No resale. See https://retailticker.com/developers/data-licence
#
# Run: Rscript nz-grocery-basket.R
# Set RETAILTICKER_ORIGIN to try another copy of the site; the public site is the default.

origin <- Sys.getenv("RETAILTICKER_ORIGIN", "https://retailticker.com")
series <- read.csv(paste0(origin, "/data/basket/series.csv"), stringsAsFactors = FALSE)
series$week <- as.Date(series$week)

# The national basket, week by week. basket_nzd is NA where too few stores were
# priced in both weeks; those rows are left out rather than estimated.
national <- series[series$group == "national", c("week", "basket_nzd", "change_pct_week", "stores")]
print(national, row.names = FALSE)

# Which chain was cheapest each week, and the gap to the dearest in dollars.
chains <- series[series$group == "banner" & !is.na(series$basket_nzd), ]
weekly <- do.call(rbind, lapply(split(chains, chains$week), function(week) {
  cheapest <- week[which.min(week$basket_nzd), ]
  data.frame(week = cheapest$week, cheapest = cheapest$name, cheapest_nzd = cheapest$basket_nzd,
             gap_nzd = round(max(week$basket_nzd) - min(week$basket_nzd), 2))
}))
print(weekly, row.names = FALSE)

# Items whose average price changed most in the latest week.
latest <- max(series$week)
items <- series[series$group == "item" & series$week == latest & !is.na(series$change_pct_week), ]
movers <- items[order(-abs(items$change_pct_week)), c("name", "basket_nzd", "change_pct_week")]
print(head(movers, 10), row.names = FALSE)

# Copy this line under any chart or table you publish.
cat(sprintf("RetailTicker. NZ Grocery Basket Index, week of %s. %s/data/basket/%s. Credit RetailTicker. No resale.\n",
            latest, origin, latest))

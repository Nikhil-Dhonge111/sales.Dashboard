# Create sales.sqlite file ---
library(DBI)
library(RSQLite)

con <- dbConnect(
  SQLite(),
  "inst/app/data/sales.sqlite"
)

dbExecute(con, "
CREATE TABLE sales (
  date TEXT,
  region TEXT,
  product TEXT,
  sales REAL,
  quantity INTEGER
)
")

dbDisconnect(con)

#Fill sample data --
library(data.table)

regions  <- c("North", "South", "West")
products <- c("A", "B")

data_list <- lapply(regions, function(r) {
  CJ(
    date = seq(as.Date("2024-01-01"), as.Date("2024-01-10"), by = "day"),
    product = products
  )[, `:=`(
    region = r,
    sales = runif(.N, 100, 500),
    quantity = sample(1:10, .N, TRUE)
  )]
})

dt_sales <- rbindlist(data_list)

#Insert into DB:
con <- dbConnect(SQLite(), "inst/app/data/sales.sqlite")
dbWriteTable(con, "sales", dt_sales, append = TRUE)
dbDisconnect(con)

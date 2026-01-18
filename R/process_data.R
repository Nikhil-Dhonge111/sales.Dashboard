process_sales_data <- function(df) {

  dt <- data.table::as.data.table(df)

  # SAFE assignment (no :=)
  dt$sale_date <- as.Date(dt$date, origin = "1899-12-30")

  metrics <- c("sales", "quantity")
  stats <- list()

  for (m in metrics) {
    stats[[m]] <- data.frame(
      mean = mean(dt[[m]], na.rm = TRUE),
      sd   = sd(dt[[m]], na.rm = TRUE)
    )
  }

  list(
    data  = dt,
    stats = stats
  )
}

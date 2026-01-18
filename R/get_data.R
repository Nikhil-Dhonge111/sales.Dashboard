get_db_con <- function() {

  # Development path
  db_path <- "inst/app/data/sales.sqlite"

  # Ensure folder exists
  if (!file.exists(db_path)) {
    stop("Database file not found: ", normalizePath(db_path, mustWork = FALSE))
  }

  # Connect
  DBI::dbConnect(RSQLite::SQLite(), db_path)
}




get_sales_data <- function(con, filters) {

  where_clause <- paste(
    sapply(names(filters), function(x) {
      paste0(x, " = ?")
    }),
    collapse = " AND "
  )

  query <- paste(
    "SELECT * FROM sales WHERE",
    where_clause
  )

  DBI::dbGetQuery(con, query, params = unname(filters))
}



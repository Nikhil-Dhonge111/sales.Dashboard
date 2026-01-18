library(DBI)
get_db_con <- function() {
  DBI::dbConnect(
    RSQLite::SQLite(),
    normalizePath("inst/app/data/sales.sqlite", mustWork = FALSE)
  )
}

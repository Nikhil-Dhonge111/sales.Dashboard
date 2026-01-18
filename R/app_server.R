library(data.table)
#' The application server-side
#'
#' @param input,output,session Internal parameters for {shiny}.
#'     DO NOT REMOVE.
#' @import shiny
#' @noRd
app_server <- function(input, output, session) {

  filters <- mod_filters_server("filters")

  sales_data <- reactive({

    req(filters())

    con <- get_db_con()
    on.exit(dbDisconnect(con))

    df <- tryCatch(
      get_sales_data(con, filters()),
      error = function(e) {
        showNotification("Database error", type = "error")
        NULL
      }
    )

    req(!is.null(df), nrow(df) > 0)

    process_sales_data(df)
  })

  output$sales_plot <- renderPlot({

    dt <- sales_data()$data

    ggplot2::ggplot(dt, ggplot2::aes(date, sales)) +
      ggplot2::geom_line() +
      ggplot2::theme_minimal() +
      ggplot2::labs(
        title = "Sales Over Time",
        x = "Date",
        y = "Sales"
      )
  })

  output$stats_table <- renderTable({

    stats <- sales_data()$stats

    data.frame(
      Metric = names(stats),
      Mean   = sapply(stats, function(x) x$mean),
      SD     = sapply(stats, function(x) x$sd)
    )
  })
}


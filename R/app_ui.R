#' The application User-Interface
#'
#' @param request Internal parameter for `{shiny}`.
#'     DO NOT REMOVE.
#' @import shiny
#' @noRd
app_ui <- function(request) {
  tagList(
    # Leave this function for adding external resources
    golem_add_external_resources(),
    # Your application UI logic
    fluidPage(
      fluidPage(
        h2("Sales Dashboard"),
        mod_filters_ui("filters"),
        hr(),
        plotOutput("sales_plot"),
        tableOutput("stats_table")
      )

    )
  )
}

#' Add external Resources to the Application
#'
#' This function is internally used to add external
#' resources inside the Shiny application.
#'
#' @import shiny
#' @importFrom golem add_resource_path activate_js favicon bundle_resources
#' @noRd
golem_add_external_resources <- function() {

  addResourcePath(
    "www",
    normalizePath("inst/app/www", mustWork = FALSE)
  )

  tags$head(
    favicon()
  )
}


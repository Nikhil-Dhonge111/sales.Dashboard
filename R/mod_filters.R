#' filters UI Function
#'
#' @description A shiny Module.
#'
#' @param id,input,output,session Internal parameters for {shiny}.
#'
#' @noRd
#'
#' @importFrom shiny NS tagList
mod_filters_ui <- function(id) {
  ns <- NS(id)

  tagList(
    selectInput(
      ns("region"),
      "Select Region",
      choices = c("North", "South", "West")
    ),
    selectInput(
      ns("product"),
      "Select Product",
      choices = c("A", "B")
    )
  )
}

#' filters Server Functions
#'
#' @noRd
mod_filters_server <- function(id) {
  moduleServer(id, function(input, output, session) {

    reactive({
      list(
        region  = input$region,
        product = input$product
      )
    })

  })
}


## To be copied in the UI
# mod_filters_ui("filters_1")

## To be copied in the server
# mod_filters_server("filters_1")

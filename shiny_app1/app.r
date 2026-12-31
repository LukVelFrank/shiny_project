library(shiny)
library(ggplot2)

# first section of the app
ui <- fluidPage(
  titlePanel("My Shiny App"),
  sidebarLayout(
    sidebarPanel(
      h3("Controls"),
      selectInput("dataset", "Choose a dataset:", choices = c("iris", "mtcars")),
      verbatimTextOutput("summary")
    ),
    mainPanel(
      h3("Results"),
      tableOutput("table"),
      plotOutput("plot")
    )
  )
)
# second section of the app
server <- function(input, output, sesion) {
  datasetInput <- reactive({
    switch(input$dataset,
           "iris" = iris,
           "mtcars" = mtcars)
  })
  
  output$summary <- renderPrint({
    summary(datasetInput())
  })
  
  output$table <- renderTable({
    head(datasetInput())
  })
  
  output$plot <- renderPlot({
    if (input$dataset == "iris") {
      ggplot(datasetInput(), aes(Sepal.Length, Sepal.Width, color = Species)) +
        geom_point() +
        labs(title = "Iris: Sepal Length vs Width")
    } else if (input$dataset == "mtcars") {
      ggplot(datasetInput(), aes(wt, mpg)) +
        geom_point() +
        labs(title = "MTCars: Weight vs MPG")
    }
  })
}

#source("ejemplo.r")  # Load the example code from ejemplo.r
shinyApp(ui = ui, server = server)

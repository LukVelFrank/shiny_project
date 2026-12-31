#library()

estado <- c('CDMX','Estado de Mexico','Jalisco','Monterrey','Oaxaca','Guerrero','Michoacan','Chihuahua','Yucatan','Queretaro','Tlaxcala','Veracruz','Sonora','Guanajuato','Nayarit','Tamaulipas','Quintana Roo','Campeche','Tabasco')

library(openxlsx)

sabanas <- read.xlsx("Libro1.xlsx", sheet = "Hoja1")


library(shiny)

# FRONT END
ui <- fluidPage(

  "SOLICITUD DE VACACIONES PANAMERICANO",
  textInput("NOMBRE", "WHAT´S YOUR NAME "),

  selectInput("state", "What's your favourite state?",
   estado , multiple = FALSE), #state.name

  dateInput("dob", "When were you born?"),
  dateRangeInput("holiday", "When do you want to go on vacation next?"),

  tableOutput("static"),
  verbatimTextOutput("code")
  
)

# BACK END
server <- function(input, output, session) {
  output$static <- renderTable(head(sabanas))
  output$code <- renderPrint({summary(sabanas)})
}

# START APP
shinyApp(ui, server)

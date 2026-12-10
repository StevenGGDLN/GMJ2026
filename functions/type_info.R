#type_contact <- function(report_params, slide_params, ...) {
  
#  read_xlsx("data/rapport data.xlsx") %>%
#    filter(report_name == report_params$report_name) %>%
#    pull(slide_params$description)
#  
#}

type_info <- function(data, report_params, slide_params, ...) {
  
  waarde <- read_xlsx("GMJ/1. config GMJ.xlsx", sheet="Info") %>%
    filter(report_name == report_params$report_name) %>%
    pull(slide_params$description)
  
  if (!is.na(slide_params$percent) &&
      slide_params$percent == "y") {
    
    waarde <- scales::percent(waarde, accuracy = 1)
    
  }
  
  waarde
  
}
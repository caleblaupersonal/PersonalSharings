# Modifying code
library(tidyverse)
library(rlang)

#
# Bulk formatting- to replace all 'hi's found in tHIs script                    # note here
# aim: want to increase code editor's productivity. best as an add-in

format_script = function(){
  
  content = read_file(rstudioapi::getActiveDocumentContext()$path)
  corrected_content = gsub(x = content,
                           pattern = "hi",                                      # note here
                           replacement = "bye")
  # write to file
  write_lines(corrected_content,
              file = rstudioapi::getActiveDocumentContext()$path,
              append = FALSE,
              sep = "")
}
format_script()


a_hi = 5
b_hi = 6
c_hi = "hi"
d_hi = 6
e_hi = 6

# would need to be very careful, work around regex identifying vs replacing, 
# perhaps by indeces. Generally very tricky... 
#

 
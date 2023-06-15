# Capturing calls
library(tidyverse)
library(rlang)

#
# For getting context for deeply nested custom functions
# aim: want to throw error upon wrong usage of multiple custom functions

# setup ---------------------------
pwd = getwd()
if (!dir.exists("sandpit")) dir.create("sandpit")
setwd("sandpit")


# first attempt ----------------------

save_rds = function(x, path){
  saveRDS(object = x, file = path)
}
save_csv = function(x, path){
  data.table::fwrite(x, file = path)
}

mtcars |> save_rds("a.csv")
read.csv("a.csv")

mtcars |> save_csv("b.rds")
readRDS("b.rds")


# revised attempt ----------------------

save_rds = function(x, path){
  check_compatible(path)
  saveRDS(object = x, file = path)
}
save_csv = function(x, path){
  check_compatible(path)
  data.table::fwrite(x, file = path)
}

check_compatible = function(path){
  
  # check path extension matches with function used
  caller_expr = sys.calls()[[sys.nframe() - 1]]
  caller_func_ext = stringr::str_remove(as.character(caller_expr[[1]]), pattern = "save_")

  file_ext = stringr::str_extract(path, pattern = "[:alpha:]*$")
  if (! identical(caller_func_ext, tolower(file_ext)))
    stop(paste0("Used ", caller_func_ext, " function, but provided ", file_ext, " as file extension"))
  
}
mtcars |> save_rds("c.csv")
mtcars |> save_csv("d.rds")


mtcars |> save_rds("c.rds")
mtcars |> save_csv("d.csv")

readRDS("c.rds")
read.csv("d.csv")

# tidy-up
list.files() |> 
  map(file.remove)

setwd(pwd)

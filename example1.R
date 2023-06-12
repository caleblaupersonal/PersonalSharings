# Unquoting
library(tidyverse)
library(rlang)

#
# Using value of variable in conjunction with dplyr functions
## aim: want to make columns 0

names(mtcars)

### soln 1- hard code ---------------
mtcars |> 
  dplyr::mutate(carb = 0) |> 
  dplyr::mutate(gear = 0) 


### failed soln ---------------------
make_me_trivial_bad = function(data, col){
  data |> 
    dplyr::mutate(col = 0)
}
mtcars |> 
  make_me_trivial_bad("carb")


### soln2- metaprogramming -----------
make_me_trivial_good = function(data, col){
  data |> 
    dplyr::mutate(!! sym(col) := 0)                                             # here
}

mtcars |> 
  make_me_trivial_good("carb") |> 
  make_me_trivial_good("gear") |> 
  make_me_trivial_good("am") |> 
  make_me_trivial_good("vs") 


# Parse & Eval
library(tidyverse)
library(rlang)

#
# Applying repetitive patterns in code
# aim: want to reduce code amount


## on base R functions =====================================
## aim: to create a long list

### soln 1- hard code -----------------------
s1 = 
  list(a = 1,
       b = 2,
       c = 3,
       d = 4,
       e = 5,
       f = 6,
       g = 7,
       h = 8,
       i = 9,
       j = 10,
       k = 11,
       l = 12,
       m = 13,
       n = 14,
       o = 15,
       p = 16,
       q = 17,
       r = 18,
       s = 19,
       t = 20,
       u = 21,
       v = 22,
       w = 23,
       x = 24,
       y = 25,
       z = 26)

### soln 2- metaprogramming -------------------
s2_code = 
  paste0(
    "list(",
    map2_chr(.x = letters, 
             .y = 1:26,
             .f = ~paste0(.x, " = ", .y)) |> 
      str_flatten(collapse = ", "),
    ")")

s2 = eval_tidy(parse_expr(s2_code))

identical(s1, s2)


## on dplyr functions ===================================
## aim: to recode lots of columns in a df

### soln 1- hard code -------------------------
s1 =
  mtcars |>
  mutate(
    carb1 = case_when(gear == carb ~ 1, TRUE ~ 0),
    
    carb2 = case_when(gear == carb ~ 1, TRUE ~ 0),
    
    carb3 = case_when(gear == carb ~ 1, TRUE ~ 0),
  )

s1

### soln 2- metaprogramming -------------------
s2_code = paste0("mtcars |> mutate(")

for (i in 1:3){
  s2_code = paste0(s2_code, 
                   "carb", i, " = case_when(gear == carb ~ 1, TRUE ~ 0),
                   ")       
}
s2_code = paste0(s2_code, ")")
cat(s2_code)

s2 = eval_tidy(parse_expr(s2_code))

all.equal(s1, s2)


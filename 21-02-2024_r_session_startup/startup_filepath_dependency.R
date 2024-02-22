
# startup files refers to HOME, currently points to H drive

# HOME is being set by R_USER
#https://stackoverflow.com/questions/53599217/how-when-is-the-home-environment-variable-set-within-r

# setting R_USER env variable before an R session starts  
#https://www.mail-archive.com/r-devel@r-project.org/msg43944.html


# create Rprofile.site in current R_HOME
site_prof_path = paste0(Sys.getenv()[["R_HOME"]], 
                       "/etc/Rprofile.site")
cat(paste('# set HOME to C/Working',
          'Sys.setenv(R_USER = "C:/Working")',
          '.libPaths("C:/Working/library")', #optional
          'message("Rprofile.site has been loaded")',
          sep = "\n"),
    file = site_prof_path)

# # check file
# file.edit(site_prof_path)


# create Rprofile in C:/Working
user_prof_path = paste0(Sys.getenv()[["R_USER"]], 
                       "/.Rprofile")

cat(paste('# reporting on startup',
          'message(paste0("R_HOME - ", Sys.getenv("R_HOME")))',
          'message(paste0("R_USER - ", Sys.getenv("R_USER")))',
          'message(paste0("User library - "), .libPaths()[[1]])',
          'message(paste0("User working directory - ", getwd()))',
          'message("User .Rprofile has been loaded")',
          sep = "\n"),
    file = user_prof_path)

# # check file
# file.edit(user_prof_path)



# noting that Sys.getenv()$HOME will still show something else
# but the startup process will point to the new path

# # inspect environment variables -------
# sys_getenv = 
#   Sys.getenv() |> as.data.frame() 
# 
# path_env_vars = data.frame(name = c("R_HOME", "User Lib", "Working Directory",
#                                 row.names(sys_getenv)),
#                            value = c(R.home(), .libPaths()[[1]], getwd(),
#                                  sys_getenv$x)
# ) 
# 
# write.csv(path_env_vars, 
#           paste0(Sys.getenv()[["USERNAME"]], ".csv")
#           )
# 
# 

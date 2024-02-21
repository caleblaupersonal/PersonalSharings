
# startup files refers to HOME, currently points to H drive

# HOME is being set by R_USER
#https://stackoverflow.com/questions/53599217/how-when-is-the-home-environment-variable-set-within-r

# setting R_USER env variable before an R session starts  
#https://www.mail-archive.com/r-devel@r-project.org/msg43944.html


siteprof_path = paste0(Sys.getenv()[["R_HOME"]], 
                       "/etc/Rprofile.site")
file.edit(siteprof_path)

cat('\n# set HOME to C\nSys.setenv(R_USER = "C:/Working")\n.libPaths("C:\Working\library")',
    file = siteprof_path)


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

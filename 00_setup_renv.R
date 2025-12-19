if (!requireNamespace("renv", quietly = TRUE)) install.packages("renv")
renv::init(bare = TRUE)

pkgs <- c(
  "tidyverse","haven","httr","jsonlite","yaml","stringdist","janitor",
  "survey","srvyr","qgcomp","splines","rms","broom","arrow","glue"
)

install.packages(setdiff(pkgs, rownames(installed.packages())))
renv::snapshot()
cat("renv initialized & snapshot saved.\n")

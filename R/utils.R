.extract_pkgs <- function(path) {
  # if .Rmd, can use PURL for getting R code
  if (grepl("\\.Rmd$", path, ignore.case = TRUE)) {
    temp_script <- tempfile(fileext = ".R")
    knitr::purl(path, output = temp_script, quiet = TRUE)
    path <- temp_script
  }

  lines <- readLines(path)
  # use regex for library(X) or require(X). cool function
  pkg_regex <- "(?:library|require)\\s*\\(\\s*[\"']?([a-zA-Z0-9.]+)"
  matches <- regmatches(lines, regexec(pkg_regex, lines))

  # Extract the first capture group (the package name)
  # take list and grab second element, which should be package name if; library[1](ggplot)[2]. If no package mark NA=
  pkgs <- vapply(matches, function(x) if(length(x) > 1) x[2] else NA_character_, character(1))
  # only keep unique packages
  unique(pkgs[!is.na(pkgs)])
}

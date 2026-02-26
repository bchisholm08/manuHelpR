#' Generate BibTeX List from Rmd Dependencies
#'
#' @param rmdFile Path to the Rmd file.
#' @param bibOutput Path and filename of where the .bib file should be saved.
#' @export
#' @importFrom knitr purl write_bib

getScriptBibTeX_list <- function(rmdFile, bibOutput){

  # NOTES: this is the first function, from the first version (v0.1.0) of the package manuHelpR. This function should ultimately
  # be a wrapper that accepts any type of file input (.R, .Rmd, shiny apps, and maybe R Notebooks (these I know nothing about))
  # and pass the file name to a separate function that handles that file type.

  # look at Zotero to see what other type of Bibliography "inputs" could be useful aside from .bib

  # add helper functions to loop the user in on what is going on (file saved to, etc)

  packages <- knitr::purl(rmdFile, output = tempfile(), quiet = TRUE) |>
    readLines() |>
    grep("library\\(|require\\(", ., value = TRUE) |>
    gsub(".*\\((.*)\\).*", "\\1", .) |>
    gsub("['\"]", "", .) |>
    unique()

  knitr::write_bib(packages, file = bibOutput)

  message(paste("BibTeX file saved @ ", bibOutput))
}

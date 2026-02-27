# write packages to bibtex
.to_bibtex <- function(packages, output_file) {
  # let knitr handle files for BibTeX...original use haha
  knitr::write_bib(packages, file = output_file)
}


# write packages to .RIS type
.to_ris <- function(packages, output_file) {
  # attempt to manually format RIS for Zotero. This will need to be thoroughly tested as no native writer exists
  ris_content <- vapply(packages, function(pkg) {
    paste0(
      "TY  - SOFT\n",
      "TI  - ", pkg, "\n",
      "ER  - \n"
    )
  }, character(1))

  writeLines(ris_content, output_file)
}

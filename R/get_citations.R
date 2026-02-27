#' Get citations for packages used in an .R or .Rmd file
#'
#' @param file Path to a .R or .Rmd file
#' @param output_file Path and filename of where the .bib file should be saved.
#' @param format The desired output format: "bib" or "ris".
#' @export

get_citations <- function(file, output_file, format = c("bib", "ris")) {
  # Match the format argument
  format <- match.arg(format)

  # 1. Extract
  pkgs <- .extract_pkgs(file)

  # 2. Guard rail: what if no packages found?
  if (length(pkgs) == 0) {
    stop("No packages found using library() or require() in this file.")
  }

  # 3. Route to the correct internal helper
  if (format == "bib") {
    .to_bibtex(pkgs, output_file)
  } else {
    .to_ris(pkgs, output_file)
  }

  message(paste("Success! Citations saved to", output_file))
}

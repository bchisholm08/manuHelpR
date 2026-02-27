
<!-- README.md is generated from README.Rmd. Please edit that file -->

# manuHelpR

…(or “Manuscript HelpeR”) is a tool for researchers to streamline
creating citations for package dependencies from .R or .Rmd files and
automatically converting them into useful file types for Zotero (and
other programs of your choosing), such as BibTeX (.bib) and RIS (.RIS).

## Installation

You can install the current version of manuHelpR from
[GitHub](https://github.com/) by running:

``` r
# install.packages("pak")
pak::pak("bchisholm08/manuHelpR")
```

## Examples

How to create your own .bib citations from an .R file.

    library(manuHelpR)

    get_citations("analysis.R", output_file = "analysisReferences.bib", format = "bib")

How to create .RIS citations from an .Rmd file

    library(manuHelpR)

    get_citations("subsetDataAnalysis.Rmd", output_file = "subsetDataAnalysis_References.ris", format = "ris")

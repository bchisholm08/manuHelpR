
<!-- README.md is generated from README.Rmd. Please edit that file -->

# manuHelpR

<!-- badges: start -->

<!-- badges: end -->

## Purpose of manuHelpR…

…is to assist researchers with streamlining information from their .R or
.Rmd files and converting them into useful file types for writing
manuscripts.

The initial inspiration for this was creating a single BibTex file from
the packages called in a script and converting them into BibTeX file
(.bib) for importing to Zotero.

## Installation

You can install the development version of manuHelpR from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("bchisholm08/manuHelpR")
```

## Example

Below is a basic example showing how to create your own .bib citations
from an inputted file.

    library(manuHelpR)

    a = "path/to/myScript.Rmd" # or .R

    b = "path/to/myCitations.bib"

    getScriptBibTeX_list(a,b)

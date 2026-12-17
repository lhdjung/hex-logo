# This script draws man/figures/logo.png, a blank logo for packages that don't
# have one yet; run from the package root. It has the same hex shape and border
# as the package logos made with logo-template.R.

fill <- "white"
border <- "black"
out <- "man/figures/logo.png"

# The places where pkgdown looks for a logo
logos <- c("logo.svg", "man/figures/logo.svg", "logo.png", out)

stopifnot(
  "Run this from the package root" = file.exists("DESCRIPTION"),
  "The package already has a logo" = !any(file.exists(logos))
)

pts <- function(x, y) paste(sprintf("%.1f,%.1f", x, y), collapse = " ")
hexs <- pts(
  c(260, 520, 520, 260, 0, 0),
  c(0, 150, 450, 600, 450, 150)
)

svg <- c(
  paste(
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 600"',
    'width="520" height="600">'
  ),
  sprintf('<clipPath id="hex"><polygon points="%s"/></clipPath>', hexs),
  sprintf(
    paste(
      '<polygon points="%s" fill="%s" stroke="%s" stroke-width="42"',
      'clip-path="url(#hex)"/>'
    ),
    hexs,
    fill,
    border
  ),
  "</svg>"
)

# Write logo to disk, at the size of usethis::use_logo()
dir.create(dirname(out), recursive = TRUE, showWarnings = FALSE)
svg_path <- tempfile(fileext = ".svg")
writeLines(svg, svg_path)
rsvg::rsvg_png(svg_path, out, width = 240)

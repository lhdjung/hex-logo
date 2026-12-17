# This script draws man/figures/logo.png; run from the package root. The text is
# set in <font>, an open font. Before drawing, install <font>.
#
# <The concept, in prose: what the picture shows, and how that relates to what
# the package does or to its name.>

family <- "<font>"

# rsvg falls back to another font without a word, so check that it finds this
# one: a sample must look different from the same sample in a made-up font
sample_in <- function(family) {
  svg <- sprintf(
    paste(
      '<svg xmlns="http://www.w3.org/2000/svg" width="600" height="120">',
      '<text x="5" y="80" font-size="60" font-family="\'%s\'">Hamburg</text>',
      "</svg>"
    ),
    family
  )
  rsvg::rsvg(charToRaw(svg))
}
stopifnot(
  "rsvg can't find the font" =
    !identical(sample_in(family), sample_in("No Such Font"))
)

# Grey placeholders: choose a palette that suits the concept
background <- "#808080"
border <- "#404040"
ink <- "#ffffff"

pts <- function(x, y) paste(sprintf("%.1f,%.1f", x, y), collapse = " ")
hexs <- pts(
  c(260, 520, 520, 260, 0, 0),
  c(0, 150, 450, 600, 450, 150)
)

# The picture. Everything here is clipped to the hex, so shapes may run off its
# edges; the border covers the outer 21 units.
content <- c(
  sprintf(
    paste(
      '<text x="260" y="%.1f" text-anchor="middle"',
      'font-family="\'%s\'" font-weight="bold"',
      'font-size="84" fill="%s">pkgname</text>'
    ),
    300 + 0.25 * 84, # lowercase centered on y = 300; for capitals, 0.35
    family,
    ink
  )
)

svg <- c(
  paste(
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 600"',
    'width="520" height="600">'
  ),
  "<defs>",
  sprintf('<clipPath id="hex"><polygon points="%s"/></clipPath>', hexs),
  "</defs>",
  '<g clip-path="url(#hex)">',
  sprintf('<rect width="520" height="600" fill="%s"/>', background),
  content,
  # the clip hides the outer half of the stroke and keeps the corners sharp
  sprintf(
    '<polygon points="%s" fill="none" stroke="%s" stroke-width="42"/>',
    hexs,
    border
  ),
  "</g>",
  "</svg>"
)

# Write logo to disk: logo.png at the size of usethis::use_logo(), which ships
# with the package, and logo-large.png for print, which .Rbuildignore keeps out
svg_path <- tempfile(fileext = ".svg")
writeLines(svg, svg_path)
rsvg::rsvg_png(svg_path, "man/figures/logo.png", width = 240)
rsvg::rsvg_png(svg_path, "man/figures/logo-large.png", width = 1040)

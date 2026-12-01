# This script draws man/figures/logo.png; run from the package root. The text is
# set in Space Grotesk, an open font. Before drawing, install Space Grotesk.
#
# <The concept, in prose: what the picture shows, and how that relates to what
# the package does or to its name.>

# rsvg falls back to another font without a word, so check it is installed
stopifnot("Space Grotesk" %in% systemfonts::system_fonts()$family)

background <- "#1d5a8e"
border <- "#0f3a5f"
ink <- "#f4ede0"

pts <- function(x, y) paste(sprintf("%.1f,%.1f", x, y), collapse = " ")
hexs <- pts(
  c(260, 511.1, 511.1, 260, 8.9, 8.9),
  c(10, 155, 445, 590, 445, 155)
)

# The picture. Everything here is clipped to the hex, so shapes may run off its
# edges; the border covers the outer 8 units.
content <- c(
  sprintf(
    paste(
      '<text x="260" y="%.1f" text-anchor="middle"',
      'font-family="Space Grotesk, sans-serif" font-weight="bold"',
      'font-size="84" fill="%s">pkgname</text>'
    ),
    300 + 0.35 * 84, # centered on y = 300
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
  "</g>",
  sprintf(
    paste(
      '<polygon points="%s" fill="none" stroke="%s" stroke-width="16"',
      'stroke-linejoin="round"/>'
    ),
    hexs,
    border
  ),
  "</svg>"
)

# Write logo to disk: logo.png at the size of usethis::use_logo(), which ships
# with the package, and logo-large.png for print, which .Rbuildignore keeps out
svg_path <- tempfile(fileext = ".svg")
writeLines(svg, svg_path)
rsvg::rsvg_png(svg_path, "man/figures/logo.png", width = 240)
rsvg::rsvg_png(svg_path, "man/figures/logo-large.png", width = 1040)

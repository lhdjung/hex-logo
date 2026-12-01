# This script draws logo-placeholder.png, a blank logo for packages that don't
# have one yet, e.g., in a grid of a developer's packages. It has the same hex
# shape and border as the package logos made with logo-template.R.

fill <- "white"
border <- "black"
out <- "logo-placeholder.png"

pts <- function(x, y) paste(sprintf("%.1f,%.1f", x, y), collapse = " ")
hexs <- pts(
  c(260, 511.1, 511.1, 260, 8.9, 8.9),
  c(10, 155, 445, 590, 445, 155)
)

svg <- c(
  paste(
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 600"',
    'width="520" height="600">'
  ),
  sprintf(
    paste(
      '<polygon points="%s" fill="%s" stroke="%s" stroke-width="16"',
      'stroke-linejoin="round"/>'
    ),
    hexs,
    fill,
    border
  ),
  "</svg>"
)

# Write logo to disk
svg_path <- tempfile(fileext = ".svg")
writeLines(svg, svg_path)
rsvg::rsvg_png(svg_path, out, width = 1040)

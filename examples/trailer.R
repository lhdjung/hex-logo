# This script draws man/figures/logo.png; run from the package root. After a
# change, rebuild the favicons with pkgdown::build_favicons(overwrite = TRUE).
#
# An analog TV with poor reception shows a ghost: the picture again, fainter
# and further right, because a reflection of the signal off a building arrives
# a little later than the signal itself. A ghost is a shifted copy that trails
# the picture, the kind of trail trailer finds in data. On the screen, the
# series is plotted with its ghost behind it. The text is set in Ubuntu Mono,
# an open font.

# rsvg falls back to another font without a word, so check it is installed
stopifnot("Ubuntu Mono" %in% systemfonts::system_fonts()$family)

wood_light <- "#e6a24a"
wood_dark <- "#b8702a"
border_color <- wood_light

pts <- function(x, y) paste(sprintf("%.1f,%.1f", x, y), collapse = " ")

# The series and its ghost, which is the same series 44 units later.
series_x <- 136 + 16 * 0:11
series_y <- c(334, 324, 338, 302, 236, 316, 344, 330, 320, 336, 326, 334)
ghost_shift <- 44

plot_series <- function(x, y, opacity) {
  line_style <- paste(
    'fill="none" stroke-linejoin="round" stroke-linecap="round"',
    'stroke-opacity="%.2f"'
  )

  c(
    # glow
    sprintf(
      paste(
        '<polyline points="%s" stroke="#7df0a8" stroke-width="9"',
        line_style,
        '/>'
      ),
      pts(x, y),
      0.25 * opacity
    ),

    # line
    sprintf(
      paste(
        '<polyline points="%s" stroke="#c9ffd9" stroke-width="3.2"',
        line_style,
        '/>'
      ),
      pts(x, y),
      opacity
    ),

    # values
    sprintf(
      paste(
        '<circle cx="%.1f" cy="%.1f" r="4.6" fill="#e6fff0"',
        'fill-opacity="%.2f"/>'
      ),
      x,
      y,
      opacity
    )
  )
}

screen_shape <- 'x="114" y="204" width="228" height="192" rx="30"'

screen <- c(
  sprintf('<rect %s fill="url(#glass)"/>', screen_shape),
  '<g clip-path="url(#screen)">',
  plot_series(series_x + ghost_shift, series_y, 0.35),
  plot_series(series_x, series_y, 1),

  # scanlines
  sprintf(
    paste0(
      '<line x1="110" y1="%d" x2="346" y2="%d" stroke="#000"',
      ' stroke-width="1.6" stroke-opacity="0.2"/>'
    ),
    seq(206, 396, 5),
    seq(206, 396, 5)
  ),

  # a highlight on the curved glass
  paste(
    '<path d="M 136,222 Q 200,212 262,216" fill="none" stroke="#fff"',
    'stroke-width="5" stroke-opacity="0.12" stroke-linecap="round"/>'
  ),
  '</g>',

  # the edge of the glass
  sprintf(
    '<rect %s fill="none" stroke="#2a1d10" stroke-width="5"/>',
    screen_shape
  )
)

# Rabbit ears: the indoor antenna that picks up the reflection. One is short and
# steep, the other long and leaning further over.
antenna <- c(
  '<g stroke="#c9ced6" stroke-width="4.5" stroke-linecap="round">',
  '<line x1="262" y1="168" x2="232" y2="124"/>',
  '<line x1="262" y1="168" x2="320" y2="102"/>',
  '</g>',
  '<circle cx="232" cy="124" r="7" fill="#c9ced6"/>',
  '<circle cx="320" cy="102" r="7" fill="#c9ced6"/>',

  # the base
  '<path d="M 232,182 Q 262,148 292,182 Z" fill="#3a2a1a"/>'
)

cabinet <- c(
  # legs
  '<g stroke="#3a2a1a" stroke-width="9" stroke-linecap="round">',
  '<line x1="136" y1="414" x2="122" y2="444"/>',
  '<line x1="384" y1="414" x2="398" y2="444"/>',
  '</g>',

  # wood, trim, and the frame of the screen
  '<rect x="90" y="178" width="340" height="244" rx="34" fill="url(#wood)"/>',
  paste(
    '<rect x="98" y="186" width="324" height="228" rx="28" fill="none"',
    'stroke="#f6c46e" stroke-width="2" stroke-opacity="0.5"/>'
  ),
  '<rect x="104" y="194" width="248" height="212" rx="34" fill="#3a2a1a"/>',

  # knobs
  '<circle cx="390" cy="246" r="19" fill="#3a2a1a"/>',
  '<circle cx="390" cy="246" r="13" fill="#e9dcc0"/>',
  paste(
    '<line x1="390" y1="246" x2="398" y2="237" stroke="#3a2a1a"',
    'stroke-width="3" stroke-linecap="round"/>'
  ),
  '<circle cx="390" cy="300" r="14" fill="#3a2a1a"/>',
  '<circle cx="390" cy="300" r="9" fill="#e9dcc0"/>',

  # speaker grille
  sprintf(
    paste(
      '<line x1="372" y1="%d" x2="408" y2="%d" stroke="#3a2a1a"',
      'stroke-width="3" stroke-linecap="round"/>'
    ),
    seq(340, 392, 8),
    seq(340, 392, 8)
  )
)

hexs <- pts(
  c(260, 511.1, 511.1, 260, 8.9, 8.9),
  c(10, 155, 445, 590, 445, 155)
)

defs <- c(
  '<defs>',
  paste(
    '<linearGradient id="bg" x1="0" y1="0" x2="0.3" y2="1">',
    '<stop offset="0" stop-color="#22344a"/>',
    '<stop offset="1" stop-color="#0f1824"/></linearGradient>'
  ),
  sprintf(
    paste(
      '<linearGradient id="wood" x1="0" y1="0" x2="0" y2="1">',
      '<stop offset="0" stop-color="%s"/>',
      '<stop offset="1" stop-color="%s"/></linearGradient>'
    ),
    wood_light,
    wood_dark
  ),
  paste(
    '<radialGradient id="glass" cx="0.45" cy="0.45" r="0.7">',
    '<stop offset="0" stop-color="#1f4a35"/>',
    '<stop offset="1" stop-color="#08140e"/></radialGradient>'
  ),
  sprintf('<clipPath id="screen"><rect %s/></clipPath>', screen_shape),
  sprintf('<clipPath id="hex"><polygon points="%s"/></clipPath>', hexs),
  '</defs>'
)

svg <- c(
  paste(
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 600"',
    'width="520" height="600">'
  ),
  defs,
  '<g clip-path="url(#hex)">',
  '<rect width="520" height="600" fill="url(#bg)"/>',
  '<g transform="translate(0,-16)">',
  antenna,
  cabinet,
  screen,
  '</g>',
  paste(
    '<text x="260" y="490" text-anchor="middle"',
    'font-family="Ubuntu Mono, DejaVu Sans Mono, monospace" font-weight="bold"',
    'font-size="70" fill="#f2c46b">trailer</text>'
  ),
  '</g>',
  sprintf(
    paste(
      '<polygon points="%s" fill="none" stroke="%s" stroke-width="16"',
      'stroke-linejoin="round"/>'
    ),
    hexs,
    border_color
  ),
  '</svg>'
)

# Write logo to disk: logo.png at the size of usethis::use_logo(), which ships
# with the package, and logo-large.png for print, which .Rbuildignore keeps out
svg_path <- tempfile(fileext = ".svg")
writeLines(svg, svg_path)
rsvg::rsvg_png(svg_path, "man/figures/logo.png", width = 240)
rsvg::rsvg_png(svg_path, "man/figures/logo-large.png", width = 1040)

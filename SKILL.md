---
name: hex-logo
description: Draw a hex logo (sticker) for an R package in code. An R script writes SVG as text and renders it with rsvg to man/figures/logo.png. Use when asked to create, redesign, port, or tweak an R package's hex logo or sticker, or to make a blank placeholder hex.
compatibility: Needs R with the packages rsvg and systemfonts.
---

# Hex logos for R packages

Each logo is one self-contained script, `man/figures/logo.R`. It builds SVG
markup as a character vector and renders it to `man/figures/logo.png` with
`rsvg`. Hand-written SVG gives exact control over geometry, gradients,
clipping, and text, and the script stays the source of truth for the logo.

## Files in this skill

Paths are relative to the folder of this file, not to the R package.

- `logo-template.R`: the skeleton that every logo shares. Copy it to
  `man/figures/logo.R` and fill it in.
- `logo-placeholder.R`: draws a blank hex of the same shape, for packages that
  don't have a logo yet. Run it from the package root instead of steps 2–6 of
  the workflow. It writes only `man/figures/logo.png`, and stops if the
  package already has a logo.
- `examples/`: finished logos. Before drawing, read the one or two that are
  closest to what you are making. They show techniques, not a house style:
  don't carry over their palettes, fonts, or illustrative look unless the
  user asks for it.
  - `strait.R`: two mirrored umbrella plots, computed with the package's own
    functions and scaled to fit the hex's geometry exactly. They are drawn
    upright and then turned as a group, from corner to corner. It's flat and
    line-drawn, and it uses `systemfonts::glyph_info()` to centre each letter
    by its ink. Its thin lines fade at favicon size, so don't follow it
    there.
  - `unsum.R`: a TeX sigma broken into pieces, with a word drawn as one bent
    tube. It turns a font glyph into a polygon with
    `systemfonts::glyph_outline()`, so the result doesn't depend on fonts at
    render time. Behind the word is a texture of histograms, each one a
    sample that the package generates.
  - `roundwork.R`: a magnifying glass. It shows linear and radial gradients
    (brass, wood, glass), a blurred drop shadow (`feGaussianBlur`), a lens
    clip path, and a part drawn along the x-axis and then rotated into place.
  - `recalc.R`: a printing calculator. It calls the package's own function to
    get the data printed on the tape, draws a dot-matrix font from a bitmap
    list, and lays out the keypad with `expand.grid()`.
  - `recalc-pocket.R`: a simpler, flat design for the same package, a pocket
    calculator with blank keys. It sets the dot-matrix letters by their own
    widths. It also draws the pkgdown favicons itself, with magick, instead of
    sending the logo to a web service.
  - `port.R`: containers stacked as the lower triangle of a correlation
    matrix and coloured by value with `colorRamp()`. It also draws a wave
    path and sets the name just below the level of the lower corners.
  - `port-porthole.R`: another design for the same package, a brass porthole
    above a ship's waterline. It shows glass made from a clip path, faint
    bands of reflection, and arcs of highlight, and it splits the background
    into two fields, with the name on the darker one.
  - `psychdsish.R`: a plate between a fork and a spoon, redrawn from a raster
    logo as a few flat shapes. It draws the name as outlines, with contours
    joined into one path per letter so that the holes stay open, and gets the
    font with `systemfonts::require_font()`.
  - `truffle.R`: a pig above ground and the name below it, also redrawn from a
    raster logo. It is traced in the pixel coordinates of the old image, which
    one transform then places in the hex. Fills and outlines are separate
    paths, so an outline can stay open where two parts of the body meet.
  - `sced.R`: a briefcase that is the hex itself, so the picture has no
    background. It's flat, with a few large shapes. The stitching is a smaller
    hex drawn side by side, with a whole number of dashes on each side so that
    all six corners match.
  - `parvenu.R`: a low-poly portrait made of triangles (`shard()` and
    `fan()`), with a named point table under `# fmt: skip`, pinstripes
    clipped to a shape, and outlined text using `paint-order="stroke"`.
  - `trailer.R`: a retro TV with rounded rects and scanlines. It gets a glow
    by putting a wide, translucent stroke under a thin line.
  - `scrutiny.R`: ports an existing raster logo to this hex. It cuts
    the subject out of a PNG with magick, embeds it as a base64 `<image>`,
    and uses `stopifnot()` to confirm that it clears the border. The name,
    kept from the old drawing, is small and low in contrast, so don't follow
    it there.

## Geometry (identical in every logo)

- `viewBox="0 0 520 600"`, centre (260, 300), pointy top. The vertices are
  (260, 0), (520, 150), (520, 450), (260, 600), (0, 450), (0, 150), so the hex
  fills the whole image, as in the tidyverse stickers.
- The sides are vertical at x = 0 and x = 520. Above y = 150, the half-width
  is `260 * y / 150`, and below y = 450, it narrows in the same way. The
  slanted edges are at 30 degrees to the horizontal.
- Apothem 260. The border covers the outer 21 units, 4% of the width, and its
  corners are sharp. Both are as in the tidyverse stickers. It is drawn with
  `stroke-width="42"`, centred on the hex's edge, and the clip cuts off the
  outer half.
- Inside the border, the tips are at y = 24 and y = 576, and the sides at
  x = 21 and x = 499, from y = 162 to y = 438. Anything that must be fully
  visible needs a further margin of about 10 units, which puts it within a hex
  distance of 229 from the centre. To check this, use the hex distance
  function from `scrutiny.R`:
  `pmax(abs(x), abs(x / 2 + sqrt(3) / 2 * y), abs(-x / 2 + sqrt(3) / 2 * y))`.
- Draw everything in one `<g clip-path="url(#hex)">`: first the background
  rect, then the content, and then the border polygon with `fill="none"` on
  top. Content may run off the edges on purpose (tape leaving through the
  top, shoulders cut off at the bottom). The clip and the border tidy it.
  Don't leave the border out of the clip: it would be cut off at the sides of
  the image but stick out at the slanted edges.

## Output size

The script writes two files from the same SVG:

- `man/figures/logo.png` at `width = 240`, which gives 240x277. This is the
  size `usethis::use_logo()` produces: twice the 139 px height of the README
  logo, so it stays sharp on high-DPI screens. It ships with the package and
  is used by the README, pkgdown, and the favicons.
- `man/figures/logo-large.png` at `width = 1040`, the sharp copy for slides
  and print. 1200 px tall is 600 dpi on a standard 2-inch sticker, so larger
  adds nothing. `.Rbuildignore` keeps it out of the package.

Never ship the large one. `man/figures/` goes into the source tarball and is
installed with the package, so every user would download it, at 3–11 times
the size of the small one and with no visible benefit. pkgdown copies all of
`man/figures/` to the website as well, which is harmless: no page loads the
large file.

## Design

- **One concept.** Show what the package does as a visual metaphor, ideally
  one that plays on its name. strait leaves a narrow channel between two
  umbrella plots. port is cargo on a quay. trailer is a TV ghost image that
  trails the picture. roundwork is a lens that magnifies the unrounding
  interval. Write the concept as a prose paragraph in the script header
  before drawing anything. If the user hasn't given a concept, offer 2–3 and
  let them choose.
- **Use package functions where they fit.** If the picture shows data and the
  overall design allows it, compute that data with the package itself, or use
  input that the package accepts, rather than drawing made-up numbers. strait
  draws its arches with `sd_max_muilwijk()`, unsum samples from
  `closure_generate()`, recalc runs `recalc_independent_t_d()`, and port uses
  a matrix that `check_corr_psd()` certifies. Load the package with
  `pkgload::load_all(quiet = TRUE)`.
- **Readable at sticker size.** The logo appears about 139 px tall in READMEs
  and 32 px as a favicon. At 139 px, the name must be easy to read. At 32 px,
  it may blur, but the main shape must still be recognizable. Use a few large
  shapes, strong contrast between the subject and the background, and no small
  text or digits that the viewer needs to read: those on port's containers and
  recalc's keys are only decoration. Set the package name large, or leave it
  out only when the image alone is distinctive.
- **Palette.** Name the main colours (background, border, text, accents) in
  variables at the top of the script. Shades used only once, such as the
  facets of parvenu's face or gradient stops, can stay inline.
- **Border colour.** The safe choice, and the usual one in the tidyverse, is a
  darker shade of the background (stringr, lubridate) or a dark neutral
  (ggplot2). On a nearly black background, use a dark grey that is lighter than
  it (tibble, tidyverse). A bright accent also works (knitr).
- **Fonts.** Use only open fonts, and name them in the header so that users
  know what to install. rsvg substitutes a font that it can't find without
  warning, so keep the check in `logo-template.R`, which stops the script when
  that happens. Looking the font up in `systemfonts::system_fonts()`, as some
  examples do, isn't enough: rsvg can't find every font listed there. The
  check also stops if the font is the very one that rsvg falls back to. If
  so, choose another font. Put the name in single quotes inside the attribute,
  as in `font-family="'Exo 2'"`. Without them, a name with a word that starts
  with a digit is invalid, and rsvg substitutes another font even though the
  check passed. Alternatively, convert the glyphs to outlines with
  `systemfonts::glyph_outline()`, as unsum does, and the rendered logo no
  longer needs the font at all.
- **Text placement.** Use `text-anchor="middle"` at x = 260. To centre a
  lowercase word vertically on a line at y, set the baseline at about
  `y + 0.25 * font_size`, half the height of an x. For capitals, use 0.35.
  Fonts differ, so for exact placement, measure the glyphs with
  `systemfonts::glyph_info()`, as strait does. Text can also be rotated.

## Code style

- Build the SVG with `sprintf()` and `paste()` in a character vector. For
  repeated elements such as ticks, keys, or scanlines, pass vectors to
  `sprintf()` instead of writing a loop.
- Write helpers only for things that repeat, such as `pts()` or a shape that
  is drawn several times.
- Comments are plain prose about what each part depicts and why it looks
  that way, not about what the code does.
- Keep lines at or under 80 characters, and split long attribute strings with
  `paste()`. Put `# fmt: skip` above hand-aligned coordinate tables.
- The script's dependencies (rsvg, systemfonts, magick, ...) don't go in
  DESCRIPTION.

## Workflow

1. Read the package (DESCRIPTION, README, main functions) to learn what it
   does.
2. Agree on the concept with the user.
3. Check whether the package already has a `man/figures/logo.R`.
   - If it does and the user wants changes to that logo, edit the script. Don't
     copy the template over it.
   - Otherwise, copy `logo-template.R` to `man/figures/logo.R` and write the
     header. This replaces any existing `logo.R`, and running the script
     replaces `logo.png` and `logo-large.png`. First make sure that the
     existing files are committed to git, or copy them to a place outside the
     package.
4. Choose a font, and install it if needed. The script stops if rsvg can't
   find it.
5. Render from the package root: `Rscript man/figures/logo.R`.
6. **Look at the result.** View both files: `logo.png` shows the logo at
   roughly README size, which is how most people will see it, and
   `logo-large.png` shows the details. Fix overlaps, shapes that collide with
   the border, weak contrast, and cramped text. Expect several rounds, and look
   again after every change. Before you finish, also view it at favicon size,
   written to a temporary folder:
   `Rscript -e 'source("man/figures/logo.R"); rsvg::rsvg_png(svg_path, "<folder>/logo-32.png", height = 32)'`.
   If you can't view images, say so, and ask the user to look and to describe
   what is off. Don't call a logo finished that nobody has looked at.
7. Connect the logo to the package (once):
   - Add `^man/figures/logo\.R$` and `^man/figures/logo-large\.png$` to
     `.Rbuildignore`.
   - Change the README.Rmd heading to
     `# pkgname <img src="man/figures/logo.png" align="right" height="139" alt="" />`
     and re-knit it. If the package has a pkgdown site, link the logo to it
     and describe the link:
     `<a href="URL"><img src="man/figures/logo.png" align="right" height="139" alt="pkgname website" /></a>`.
     These are the lines `usethis::use_logo()` prints.
     `use_logo()` itself isn't needed because the script already writes the
     right size. Run non-interactively, it also won't replace an existing
     logo unless `options(usethis.overwrite = TRUE)` is set and the package
     uses git.
   - pkgdown finds `man/figures/logo.png` automatically, unless there is a
     `logo.svg` in `man/figures/`, or a `logo.svg` or `logo.png` in the package
     root. It uses those first, so the website and the favicons would keep the
     old logo. If there is one, ask the user whether to remove it.
   - After every logo change, rebuild the favicons with
     `pkgdown::build_favicons(overwrite = TRUE)`. It calls a web service, so
     ask the user first. The favicons go in `pkgdown/favicon/`, so make sure
     `.Rbuildignore` has `^pkgdown$`.

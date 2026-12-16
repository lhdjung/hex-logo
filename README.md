# hex-logo

A [Claude Code](https://claude.com/claude-code) skill for drawing hex logos for
R packages in code. Claude writes an R script, `man/figures/logo.R`, that builds
the logo as SVG and renders it to PNG. The script stays in your package, so you
can tweak and redraw the logo at any time.

## Installation

Copy or symlink this folder to `~/.claude/skills/hex-logo`. From inside the
folder:

```sh
mkdir -p ~/.claude/skills
ln -s "$PWD" ~/.claude/skills/hex-logo
```

You also need two R packages:

```r
install.packages(c("rsvg", "systemfonts"))
```

Some of the examples need more, such as magick or the package whose logo they
draw.

## Usage

Open Claude Code in your R package and ask for a logo:

> Draw a hex logo for this package.

Claude reads the package, suggests a few concepts unless you bring your own,
and then draws and revises the logo. You get two files:

- `man/figures/logo.png`, 240 pixels wide, for the README and pkgdown
- `man/figures/logo-large.png`, 1040 pixels wide, for slides and stickers. It
  is kept out of the built package.

For a blank hex until you have a real logo, ask for a placeholder.

## Contents

- `SKILL.md`: the instructions Claude follows
- `logo-template.R`: the starting point for a new logo
- `logo-placeholder.R`: draws the blank hex
- `examples/`: the logo scripts of eight R packages. They are there to be
  read; some run only inside their own package.

## License

MIT. See [LICENSE](LICENSE).

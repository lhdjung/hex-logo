# hex-logo

A skill that teaches AI coding agents to draw hex logos for R packages in code.
The agent writes an R script, `man/figures/logo.R`, that builds the logo as SVG
and renders it to PNG. The script stays in your package, so you can tweak and
redraw the logo at any time.

![Hex logos of parvenu, port, recalc, scrutiny, strait, roundwork, trailer,
unsum, psychdsish, truffle, and sced, with a second design each for port and
recalc](examples/logos.png)

The skill follows the open [Agent Skills](https://agentskills.io) format, so it
isn't tied to one model or vendor. It works best with a model that can view
images, because the agent checks its own drawings.

## Installation

Clone the repository into your agent's skills folder. The clone must be called
`hex-logo`, like the skill. Codex, Gemini CLI, and GitHub Copilot read
`~/.agents/skills`:

```sh
git clone https://github.com/lhdjung/hex-skill.git ~/.agents/skills/hex-logo
```

Claude Code reads `~/.claude/skills`:

```sh
git clone https://github.com/lhdjung/hex-skill.git ~/.claude/skills/hex-logo
```

For other agents, look up the skills folder in their documentation. If yours
doesn't support skills, clone the repository anywhere and tell the agent to
follow `SKILL.md`.

You also need two R packages:

```r
install.packages(c("rsvg", "systemfonts"))
```

Some of the examples need more, such as pkgload, magick, base64enc, or the
package whose logo they draw.

## Usage

Open your agent in your R package and ask for a logo:

> Draw a hex logo for this package.

The agent reads the package, suggests a few concepts unless you bring your own,
and then draws and revises the logo. You get two files:

- `man/figures/logo.png`, 240 pixels wide, for the README and pkgdown
- `man/figures/logo-large.png`, 1040 pixels wide, for slides and stickers. It
  is kept out of the built package.

For a blank hex until you have a real logo, ask for a placeholder.

## Contents

- `SKILL.md`: the instructions the agent follows
- `logo-template.R`: the starting point for a new logo
- `logo-placeholder.R`: draws the blank hex
- `examples/`: the logo scripts of eleven R packages, two of which have two
  designs. They are there to be read; some run only inside their own package.

## License

MIT. See [LICENSE](LICENSE).

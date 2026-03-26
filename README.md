<p align="center">
  <br>
  <code>⏣─⊶━━⊱</code>&nbsp;&nbsp;<strong>V E S P E R</strong>&nbsp;&nbsp;<code>⊰━━⊷─⏣</code>
  <br><br>
  <em>A celestial instrument panel for your terminal.</em>
  <br><br>
  <a href="https://starship.rs">Starship</a> prompt theme with esoteric framing, unified git diagnostics, and a warm gold-on-dark palette.
  <br><br>
  <img src="https://img.shields.io/badge/starship-%E2%89%A51.0-gold?style=flat-square" alt="Starship">
  <img src="https://img.shields.io/badge/nerd_fonts-required-blue?style=flat-square" alt="Nerd Fonts">
  <img src="https://img.shields.io/badge/license-MIT-green?style=flat-square" alt="MIT License">
</p>

---

<p align="center">
  <img src="screenshot.png" alt="Vesper prompt in action" width="800">
</p>

## Features

- **Sacred geometry framing** -- `⏣─⊶━━⊱` benzene ring bookends with ornate connectors wrap your working context
- **Unified git status** -- circled operators (`⊕ ⊖ ⊗ ⊘ ⊙ ⊛`) from a single visual family, no clutter
- **Two-line layout** -- instrument panel on line 1, clean input on line 2
- **Warm-on-dark palette** -- gold paths, emerald branches, copper changes, crimson errors, silver diagnostics
- **Smart directory** -- repo-rooted inside git, fish-style truncation elsewhere
- **Right-aligned diagnostics** -- command duration, language versions, and time float to the right
- **Nerd Font icons** -- Node.js, Python, Rust, Go, and Docker detected automatically

## Layout

```
⏣─⊶━━⊱ ~/d/project ⊰━━⊷─◈─⊶━━⊱ main ⊕⊘⊙ ⊰━━⊷─⏣       ⟐ 3s ·  v20 · 23:30
 ⊕
```

| Region | Content |
|--------|---------|
| `⏣─⊶━━⊱ ... ⊰━━⊷` | Directory path |
| `─◈─⊶━━⊱ ... ⊰━━⊷─⏣` | Git branch + status (only in repos) |
| Right side | Command duration, language versions, time |
| Line 2 | `⊕` success / `⊗` failure |

## Git Status Symbols

| Symbol | Meaning | Color |
|--------|---------|-------|
| `⊛` | Clean | Gold |
| `⊕` | Staged | Emerald |
| `⊘` | Modified | Copper |
| `⊙` | Untracked | Violet |
| `⊖` | Deleted | Crimson |
| `⊗` | Conflicted | Amber |
| `⊞` | Stashed | Silver |
| `⇡` `⇣` | Ahead / Behind | Default |

## Prerequisites

- [Starship](https://starship.rs) v1.0+
- A [Nerd Font](https://www.nerdfonts.com/) (e.g., Geist Mono NF, JetBrains Mono NF)
- A terminal with Unicode support and a dark background

## Install

```bash
git clone https://github.com/pattynextdoor/vesper.git
cd vesper
./install.sh install
```

Then add Starship to your shell if you haven't already:

```bash
# ~/.zshrc
eval "$(starship init zsh)"

# ~/.bashrc
eval "$(starship init bash)"

# ~/.config/fish/config.fish
starship init fish | source
```

Open a new terminal tab to see Vesper.

## Restore

To restore your previous Starship config:

```bash
./install.sh restore
```

Your original config is backed up to `~/.config/starship.toml.vesper-backup` on first install.

## Palette

| Role | Color | Hex |
|------|-------|-----|
| Path / structure | Gold | `#D4A017` |
| Highlights | Amber | `#FFBF00` |
| Git branch | Emerald | `#50C878` |
| Git status | Copper | `#B87333` |
| Errors | Crimson | `#DC143C` |
| Diagnostics | Silver | `#808080` |
| Accents | Violet | `#9370DB` |
| Frame | Antique gold | `#B8963E` |

## Transient Prompt

Vesper includes a transient prompt that collapses previous prompts to just `⊕ command` (or `⊗ command` for failures) as you work. This keeps your scrollback clean while the current prompt stays full.

Requires sourcing `vesper.zsh` after Starship init in your `.zshrc`:

```bash
eval "$(starship init zsh)"
source /path/to/vesper/vesper.zsh
```

To disable:

```bash
export VESPER_TRANSIENT=0
```

## Customization

Vesper is a single `starship.toml` file. Edit `~/.config/starship.toml` directly or modify `starship.toml` in this repo and re-run `./install.sh install`.

See the [Starship configuration docs](https://starship.rs/config/) for all available options.

## License

MIT

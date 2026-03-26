# Vesper - Design Spec

An esoteric/divine machinery Starship prompt theme blending celestial clockwork, alchemical symbolism, and sacred geometry.

## Aesthetic

- **Primary:** Celestial clockwork + alchemical symbolism
- **Secondary:** Sacred geometry for structural framing
- **Accent:** Angelic glyph (`꧁` / `꧂`) as outermost bookends

## Layout

Two-line prompt with right-prompt diagnostics.

### Line 1 - Left (Navigation/State)

Framed schematic with box-drawing connectors and sacred bookends:

```
꧁═══⊱ ~/dev/project ⊰══◈══⊱ main ☉ ⊰═══꧂
```

- `꧁` / `꧂` — sacred bookends (outermost)
- Directory — repo-rooted inside git, fish-style outside
- Git branch + alchemical status symbols

### Line 1 - Right (Diagnostics, unframed)

```
⟐ 3s ·  v20 · 🐍 venv · 14:32
```

- Command duration (2s threshold, `⟐` prefix)
- Language versions: Node, Python, Rust, Go (Nerd Font icons)
- Virtual env / Docker context / nvm indicator
- 24-hour time

### Line 2 - Input

```
⊕   (gold — success)
⊗   (crimson — failure)
```

## Color Palette (dark background)

| Role | Color | Usage |
|------|-------|-------|
| Primary | Gold / Amber | Path, prompt char, bookends, framing |
| Git | Copper / Emerald | Branch, status symbols |
| Error | Crimson | Failed prompt char, conflict indicator |
| Diagnostics | Silver | Time, duration, language versions |
| Accent | Violet | Reserved for special states |

## Git Status Symbols (Alchemical)

| State | Symbol | Meaning |
|-------|--------|---------|
| Clean | `☉` | Perfection — gold sun |
| Modified | `☿` | Mercury — flux/transmutation |
| Staged | `◈` | Crystal forming |
| Untracked | `✦` | New star in the firmament |
| Deleted | `🜂` | Alchemical fire — consumed |
| Ahead | `⇡` | Standard |
| Behind | `⇣` | Standard |
| Conflicted | `⊗` | Machinery jammed (amber) |
| Stashed | `⊞` | Sealed container |

## Prototype Directions

### Option A: Unhinged Celestial Instrument (Practical)

Ornate inline connectors, flows naturally with variable-length content:

```
꧁─⊶━━⊱ ~/dev/project ⊰━━⊷─◈─⊶━━⊱ main ☉ ⊰━━⊷─꧂    ⟐ 3s ·  v20 · 14:32
⊕
```

### Option B: Full Astrolabe (Ambitious)

Full box-frame with corner ornaments:

```
╔═⊶⟐⊷══════════════════════════════════════════════⊶⟐⊷═╗
║ ꧁ ⊱ ~/dev/project ⊰ ━◈━ main ☉ ━⊛━               ⌖ ║
╚═⊶⟐⊷══════════════════════════════════════════════⊶⟐⊷═╝
⊕                                                           ⟐ 3s ·  v20 · 14:32
```

Both will be prototyped and compared.

## Segments Enabled

- Directory (always)
- Git branch + status (in repos)
- Exit status (prompt char change)
- Command duration (> 2s)
- Node.js, Python, Rust, Go versions (in projects)
- Python venv, Docker context, nvm (when active)
- Time (right prompt, always)

## Tech

- Starship prompt (TOML config)
- Nerd Fonts (already installed)
- zsh shell on macOS

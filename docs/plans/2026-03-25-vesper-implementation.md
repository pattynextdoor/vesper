# Vesper Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Build two prototype Starship prompt themes (Option A: Unhinged Celestial Instrument, Option B: Full Astrolabe) with an esoteric divine machinery aesthetic, then compare them.

**Architecture:** Single TOML config file per prototype, using Starship's format strings with Unicode box-drawing and esoteric glyphs. A custom color palette named "vesper" provides the gold/copper/crimson/silver tones. The `$fill` module bridges left and right content on the top line. A symlink or copy script switches between prototypes.

**Tech Stack:** Starship (v1.24.2), TOML config, zsh, Nerd Fonts

---

### Task 1: Create the Vesper color palette and base config structure

**Files:**
- Create: `option-a.toml`

**Step 1: Create the base TOML with palette and top-level settings**

The palette defines all colors used across both prototypes. We start with Option A and will copy/modify for Option B.

```toml
"$schema" = 'https://starship.rs/config-schema.json'
palette = "vesper"
add_newline = true
command_timeout = 1000

[palettes.vesper]
# Primary - Gold/Amber (main structure, path, bookends)
gold = "#D4A017"
amber = "#FFBF00"
bright_gold = "#FFD700"

# Git - Copper/Emerald
copper = "#B87333"
emerald = "#50C878"
patina = "#4A9E7D"

# Error
crimson = "#DC143C"

# Diagnostics - Silver
silver = "#C0C0C0"
dim_silver = "#808080"

# Accents
violet = "#9370DB"
deep_blue = "#1a1a3e"

# Framing
frame = "#8B7536"
frame_dim = "#5C4D24"
```

**Step 2: Commit**

```bash
git add option-a.toml
git commit -m "🔧 chore: add vesper color palette and base config"
```

---

### Task 2: Build the format string for Option A (Unhinged Celestial Instrument)

**Files:**
- Modify: `option-a.toml`

**Step 1: Add the format and right_format strings**

Option A layout:
```
꧁─⊶━━⊱ ~/dev/project ⊰━━⊷─◈─⊶━━⊱ main ☉ ⊰━━⊷─꧂
⊕
```

The `$fill` module pads the space between left content and the right bookend `꧂` is tricky — Starship's `right_format` is a separate line area. Instead, we use `$fill` to push the closing `꧂` to the right side of line 1.

Actually, the closing bookend should sit right after the last segment, not pushed to the right. The right_format handles the diagnostics independently.

```toml
format = """
[꧁─⊶━━⊱ ](fg:frame)$directory[⊰━━⊷](fg:frame)$git_branch$git_status[⊷─꧂](fg:frame)\n$character"""

right_format = """$cmd_duration$nodejs$python$rust$golang$docker_context$time"""
```

Note: The git segment connector `─◈─⊶━━⊱ ... ⊰━━` only appears when inside a git repo. We handle this with conditional groups in the git_branch format.

**Step 2: Add the fill module**

```toml
[fill]
symbol = '─'
style = 'fg:frame_dim'
```

**Step 3: Commit**

```bash
git add option-a.toml
git commit -m "✨ feat: add Option A format string (unhinged celestial instrument)"
```

---

### Task 3: Configure the character module (⊕ / ⊗)

**Files:**
- Modify: `option-a.toml`

**Step 1: Add character config**

```toml
[character]
success_symbol = '[⊕](bold fg:gold)'
error_symbol = '[⊗](bold fg:crimson)'
vimcmd_symbol = '[⊘](bold fg:violet)'
```

**Step 2: Commit**

```bash
git add option-a.toml
git commit -m "✨ feat: add alchemical prompt character (⊕ success / ⊗ failure)"
```

---

### Task 4: Configure the directory module (repo-rooted + fish-style)

**Files:**
- Modify: `option-a.toml`

**Step 1: Add directory config**

Repo-rooted inside git repos, fish-style (1 char per parent) everywhere else. The `repo_root_style` makes the repo name stand out.

```toml
[directory]
format = '[$path]($style)[$read_only]($read_only_style)'
style = 'fg:amber'
repo_root_style = 'bold fg:bright_gold'
truncate_to_repo = true
truncation_length = 8
truncation_symbol = '…/'
fish_style_pwd_dir_length = 1
read_only = ' 🔒'
read_only_style = 'fg:crimson'
```

**Step 2: Commit**

```bash
git add option-a.toml
git commit -m "✨ feat: configure directory with repo-root and fish-style truncation"
```

---

### Task 5: Configure git_branch and git_status with alchemical symbols

**Files:**
- Modify: `option-a.toml`

**Step 1: Add git_branch config**

The branch segment includes its own framing connectors so they only appear when inside a git repo.

```toml
[git_branch]
format = '[─◈─⊶━━⊱ ](fg:frame)[$symbol$branch]($style)[ ](fg:frame)'
symbol = ' '
style = 'bold fg:emerald'
truncation_length = 30
truncation_symbol = '…'
```

**Step 2: Add git_status config with alchemical symbols**

```toml
[git_status]
format = '([$all_status$ahead_behind]($style)[⊰━━](fg:frame))'
style = 'fg:copper'
conflicted = '[⊗](fg:amber)'
ahead = '⇡${count}'
behind = '⇣${count}'
diverged = '⇡${ahead_count}⇣${behind_count}'
up_to_date = '[☉](fg:bright_gold)'
untracked = '[✦](fg:violet)${count}'
stashed = '[⊞](fg:dim_silver)${count}'
modified = '[☿](fg:copper)${count}'
staged = '[◈](fg:emerald)${count}'
renamed = '[»](fg:copper)${count}'
deleted = '[🜂](fg:crimson)${count}'
typechanged = '[~](fg:copper)'
```

**Step 3: Commit**

```bash
git add option-a.toml
git commit -m "✨ feat: add alchemical git symbols and branch framing"
```

---

### Task 6: Configure right-format modules (diagnostics panel)

**Files:**
- Modify: `option-a.toml`

**Step 1: Add cmd_duration**

```toml
[cmd_duration]
min_time = 2000
format = '[⟐ $duration ](fg:dim_silver)'
style = 'fg:silver'
```

**Step 2: Add language modules with Nerd Font icons**

```toml
[nodejs]
format = '([ $version ](fg:emerald))'
symbol = ''
detect_extensions = ['js', 'mjs', 'cjs', 'ts', 'mts', 'cts']

[python]
format = '([ $version( $virtualenv) ](fg:amber))'
symbol = ''
style = 'fg:amber'

[rust]
format = '([ $version ](fg:copper))'
symbol = ''
style = 'fg:copper'

[golang]
format = '([ $version ](fg:patina))'
symbol = ''
style = 'fg:patina'
```

**Step 3: Add docker_context**

```toml
[docker_context]
format = '([ $context ](fg:violet))'
symbol = ''
only_with_files = true
```

**Step 4: Add time module**

```toml
[time]
disabled = false
format = '[· $time](fg:dim_silver)'
time_format = '%H:%M'
style = 'fg:dim_silver'
```

**Step 5: Commit**

```bash
git add option-a.toml
git commit -m "✨ feat: add diagnostic panel (duration, languages, docker, time)"
```

---

### Task 7: Disable unused modules

**Files:**
- Modify: `option-a.toml`

**Step 1: Disable modules we don't want**

```toml
[battery]
disabled = true

[username]
disabled = true

[hostname]
disabled = true
```

**Step 2: Commit**

```bash
git add option-a.toml
git commit -m "🔧 chore: disable unused modules"
```

---

### Task 8: Create Option B (Full Astrolabe)

**Files:**
- Create: `option-b.toml` (copy from `option-a.toml`, modify format strings)

**Step 1: Copy Option A as base**

```bash
cp option-a.toml option-b.toml
```

**Step 2: Replace the format string with Astrolabe layout**

Option B layout uses full box-drawing framing:
```
╔═⊶⟐⊷══⊱ ~/dev/project ⊰══◈══⊱ main ☉ ⊰══⊶⟐⊷═══════════════╗
╚═⊶⟐⊷══════════════════════════════════════════════════⊶⟐⊷═══╝
⊕                                              ⟐ 3s ·  v20 · 14:32
```

The `$fill` module fills the top-right and bottom of the frame with `═`. This is the key difference from Option A.

Modify `option-b.toml`:

```toml
format = """
[╔═⊶⟐⊷══⊱ ](fg:frame)$directory$git_branch$git_status[⊶⟐⊷](fg:frame)$fill[╗](fg:frame)
[╚═⊶⟐⊷](fg:frame)$fill[⊶⟐⊷═══╝](fg:frame)
$character"""

[fill]
symbol = '═'
style = 'fg:frame_dim'
```

Note: The git_branch format needs adjustment for Option B — different connectors:

```toml
[git_branch]
format = '[══◈══⊱ ](fg:frame)[$symbol$branch]($style)[ ](fg:frame)'
```

And git_status closing connector changes:

```toml
[git_status]
format = '([$all_status$ahead_behind]($style)[⊰══](fg:frame))'
```

**Step 3: Commit**

```bash
git add option-b.toml
git commit -m "✨ feat: add Option B (full astrolabe) variant"
```

---

### Task 9: Create install/switch script

**Files:**
- Create: `install.sh`

**Step 1: Write a script that symlinks or copies the chosen option to ~/.config/starship.toml**

```bash
#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$HOME/.config/starship.toml"

usage() {
    echo "Usage: $0 [a|b|restore]"
    echo "  a       - Install Option A (Unhinged Celestial Instrument)"
    echo "  b       - Install Option B (Full Astrolabe)"
    echo "  restore - Restore original starship.toml from backup"
    exit 1
}

[[ $# -lt 1 ]] && usage

# Backup existing config if not already backed up
if [[ -f "$TARGET" && ! -f "$TARGET.vesper-backup" ]]; then
    cp "$TARGET" "$TARGET.vesper-backup"
    echo "Backed up existing config to $TARGET.vesper-backup"
fi

case "$1" in
    a) cp "$SCRIPT_DIR/option-a.toml" "$TARGET" && echo "Installed Option A (Unhinged)" ;;
    b) cp "$SCRIPT_DIR/option-b.toml" "$TARGET" && echo "Installed Option B (Astrolabe)" ;;
    restore)
        if [[ -f "$TARGET.vesper-backup" ]]; then
            cp "$TARGET.vesper-backup" "$TARGET"
            echo "Restored original config"
        else
            echo "No backup found"
            exit 1
        fi
        ;;
    *) usage ;;
esac
```

**Step 2: Make executable and commit**

```bash
chmod +x install.sh
git add install.sh
git commit -m "🔧 chore: add install/switch script with backup support"
```

---

### Task 10: Add Starship init to .zshrc (manual step)

**Files:**
- Modify: `~/.zshrc` (user confirmation required)

**Step 1: Confirm with user before modifying .zshrc**

Starship is not currently initialized in the shell. The user's `.zshrc` uses Oh My Zsh with the "jonathan" theme. We need to add:

```bash
eval "$(starship init zsh)"
```

This should go at the END of `.zshrc` (after Oh My Zsh sourcing, so it overrides the Oh My Zsh prompt). Alternatively, the user may want to disable the Oh My Zsh theme first.

**Ask user:** "Should I add the Starship init line to your .zshrc? This will override the Oh My Zsh jonathan theme for your prompt. Oh My Zsh plugins will still work."

**Step 2: If approved, add the init line**

**Step 3: Commit is not appropriate for .zshrc (not in this repo)**

---

### Task 11: Test and iterate

**No files to modify — this is a verification step.**

**Step 1: Install Option A**

```bash
./install.sh a
```

**Step 2: Ask user to open a new terminal tab and verify the prompt renders correctly**

Things to check:
- Bookends `꧁` and `꧂` render properly
- Connectors `─⊶━━⊱` and `⊰━━⊷─` display as intended
- Colors match the palette (gold path, emerald git, silver diagnostics)
- Git status symbols appear correctly in a dirty repo
- `⊕` shows on success, `⊗` on failure (run `false` to test)
- Right prompt shows time
- Command duration appears after a long command (`sleep 3`)
- Language versions appear in relevant project directories

**Step 3: Install Option B and repeat**

```bash
./install.sh b
```

**Step 4: Compare and decide which to refine further**

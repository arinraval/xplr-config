# xplr-config

Personal Lua configuration (`init.lua`) for [xplr](https://github.com/sayanarijit/xplr): a hackable, minimal, and fast terminal file explorer for Linux. 

<img width="2560" height="1600" alt="xplr-config_preview" src="https://github.com/user-attachments/assets/053ccc52-2f76-40ac-94a2-1c18fcf93b77" />

## Features

- **Custom File Icons & Color Coding:** Maps Nerd Font icons and extension-specific terminal colors across programming languages (Python, Lua, C/C++, Java, QML), LaTeX/BibTeX, archives, media, and Office/OpenDocument suites.
- **Custom Table Layout:** Replaces the default layout (`no_help_no_selection`) with a 6-column table displaying **Name**, **Binary Size** (`KiB`/`MiB`/`GiB`), **Human-Readable File Type** (resolved via extension and MIME type), **ISO-8601 Timestamps** (`YYYY-MM-DD HH:MM:SS`), **Permissions**, and **Owner Username** (resolved from `/etc/passwd`).
- **Context-aware file opener:**
  - Opens plain text and config files (`.txt`, `.lua`, `.toml`, `.json`, `.conf`, `.ini`) directly in **Neovim**.
  - Automatically routes PDFs based on filename or directory path—opening academic papers, journals, and textbooks in **Sioyek**, and standard PDFs in **Zathura**.
  - Falls back to `xdg-open` for other file formats.
- **Bulk Renaming:** integrates `renamer` with Neovim to batch-rename selected files (or all files in current directory).

## Prerequisites

- [xplr](https://xplr.deven/install) (`v1.0.1` compatible on Linux)
- A [Nerd Font](https://nerdfonts.com) installed and active in your terminal emulator for file/directory icons
- **Build tools:** `git`, `cargo`, `tar` / Rust toolchain
- **External tools used for custom keybindings:**
  - `nvim` (for editing text/config files and bulk renaming)
  - `zathura` (default PDF viewer)
  - `sioyek` (academic/research PDF viewer)
  - `pdfcraft` (optional PDF opener via `Shift+P`)
  - `renamer` (for bulk renaming via `Shift+R`)
  - `xdg-open` (fallback system opener)

## Installation
### 1. Install `xplr`
**Distro-universal (source-compiled)**
```bash
git clone https://github.com/sayanarijit/xplr.git
cd xplr
cargo build --locked --release
sudo cp target/release/xplr /usr/local/bin/
```
**Distro-universal (prebuilt binary)**
```bash
wget https://github.com/sayanarijit/xplr/releases/latest/download/xplr-linux.tar.gz
tar xzvf xplr-linux.tar.gz
sudo mv xplr /usr/local/bin/
```
**Via Cargo (Alternative Universal):**
```bash
cargo install --locked xplr
```

**Arch / Arch-based distros**
```bash
sudo pacman -S xplr

```
### 2. Clone this configuration

1. **Back up your existing configuration** (if present):
   ```bash
   mv ~/.config/xplr ~/.config/xplr.bak
   ```

2. **Clone this repository into `~/.config/xplr`:**
   ```bash
   git clone https://github.com/arinraval/xplr-config ~/.config/xplr
   ```

3. **Launch `xplr`:**
   ```bash
   xplr
   ```
## Keybindings
| Key | Action |
| --- | --- |
| `Enter` / `l` / `→` | Open file or enter directory |
| `Shift + Z` | Open PDF in Zathura |
| `Shift + S` | Open PDF in Sioyek |
| `Shift + P` | Open PDF in PDFcraft |
| `Shift + R` | Bulk rename files using Neovim |

All unmodified keybindings retain the default xplr behaviour.

Bulk renaming operates on selected files, or all
entries in the current directory if none are selected.

# ⚡ Neovim Config

A lightweight, keyboard-driven Neovim setup built for daily programming.

The goal of this configuration is to stay minimal while providing essential features of a modern editor: project navigation, fuzzy finding, AI code completion, and terminal integration.

## ✨ Features

* ⚡ Lightweight, keyboard-first workflow
* 🔍 Project navigation and fuzzy search
* 🎨 Syntax highlighting and AI completion
* 🧠 Language support with built-in Neovim autocompletion
* 🌐 SSH clipboard and integrated terminal


## 🚀 Installation

### 🛠 Requirements

- Neovim 0.12+
- Git
- ripgrep
- curl, tar and gzip
- CA certificates
- Node.js and npm (tested with Node.js v26.14.0)
- Pyright


```bash
git clone https://github.com/Chewrs/nvim-config.git ~/.config/nvim
nvim
```
Plugins are installed automatically when Neovim starts.

## 📦 Plugins

| Plugin | Purpose |
| :--- | :--- |
| lazy.nvim | Plugin manager |
| nvim-tree.lua | File explorer |
| bufferline.nvim | Buffer tabs |
| fzf | Fuzzy finder engine |
| fzf.vim | File and text search commands |
| nvim-lspconfig | language server configuration |
| copilot.vim | AI code completion |
| gitsigns.nvim | Mark Git changes |

## ⌨️ Keybindings

**Leader Key**

`<leader>` = `Space`

| Key | Action |
| :--- | :--- |
| `<leader> + Backtick` | Open workspace |
| `jk` | Exit insert or terminal mode |
| `<leader> + s` | Save file |
| `<leader> + wq` | Save and quit all |
| `<leader> + q` | Quit all |
| `<leader> + '` | Toggle file tree |
| `<leader> + .` | Switch window |
| `J` | Half-page down, centered |
| `K` | Half-page up, centered |
| `<leader> + ff` | Find files |
| `<leader> + fg` | Search text in project |
| `<leader> + h` | Previous buffer |
| `<leader> + l` | Next buffer |
| `<leader> + x` | Close current buffer |
| `<leader> + t` | Open terminal in new tab |
| `<leader> + d` | Delete without yanking |
| `Tab` | Accept a completion when the menu is open (insert mode) |
| `<leader> + Tab` | Accept a GitHub Copilot suggestion (insert mode) |

## 📝 Note: Platform-Specific Setup

Install the required system dependencies before launching Neovim.

### macOS

```bash
brew install neovim git ripgrep curl node
```

### Ubuntu / Debian

```bash
sudo apt update
sudo apt install git ripgrep curl tar gzip ca-certificates
```
Install [NVM](https://github.com/nvm-sh/nvm):

```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.41.0/install.sh | bash
```

Restart the terminal, then install Node.js:

```bash
nvm install 26
nvm use 26
npm install -g pyright
```

### GitHub Copilot

Authenticate once inside Neovim:

```vim
:Copilot setup
```
### Language servers

Pyright is enabled by default. Install the required packages using `npm install -g`, add the server names to `vim.lsp.enable()` in `init.lua`, and restart Neovim.

| Language | npm packages | Server name |
| :--- | :--- | :--- |
| Python | `pyright` | `pyright` |
| JavaScript / TypeScript | `typescript@6`, `typescript-language-server` | `ts_ls` |
| Bash | `bash-language-server` | `bashls` |
| HTML, CSS, JSON | `vscode-langservers-extracted` | `html`, `cssls`, `jsonls` |

Run `:checkhealth vim.lsp` to verify your setup.

See [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) for more language servers.

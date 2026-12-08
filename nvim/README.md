# kickstart.nvim

## Introduction

A starting point for Neovim that is:

* Small
* Single-file
* Completely Documented

**NOT** a Neovim distribution, but instead a starting point for your configuration.

## Installation

### Install Neovim

Kickstart.nvim targets *only* the latest
['stable'](https://github.com/neovim/neovim/releases/tag/stable) and latest
['nightly'](https://github.com/neovim/neovim/releases/tag/nightly) of Neovim.
If you are experiencing issues, please make sure you have at least the latest
stable version. Most likely, you want to install neovim via a [package
manager](https://github.com/neovim/neovim/blob/master/INSTALL.md#install-from-package).
To check your neovim version, run `nvim --version` and make sure it is not
below the latest
['stable'](https://github.com/neovim/neovim/releases/tag/stable) version. If
your chosen install method only gives you an outdated version of neovim, find
alternative [installation methods below](#alternative-neovim-installation-methods).

### Install External Dependencies

External Requirements:
- Basic utils: `git`, `make`, `unzip`, C Compiler (`gcc`)
- [ripgrep](https://github.com/BurntSushi/ripgrep#installation),
  [fd-find](https://github.com/sharkdp/fd#installation)
- [tree-sitter CLI](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md#installation)
- Clipboard tool (xclip/xsel/win32yank or other depending on the platform)
- A [Nerd Font](https://www.nerdfonts.com/): optional, provides various icons
  - if you have it set `vim.g.have_nerd_font` in `init.lua` to true
- Emoji fonts (Ubuntu only, and only if you want emoji!) `sudo apt install fonts-noto-color-emoji`
- Language Setup:
  - If you want to write Typescript, you need `npm`
  - If you want to write Golang, you will need `go`
  - etc.

> [!NOTE]
> See [Install Recipes](#Install-Recipes) for additional Windows and Linux specific notes
> and quick install snippets

### Install Kickstart

> [!NOTE]
> [Backup](#FAQ) your previous configuration (if any exists)

Neovim's configurations are located under the following paths, depending on your OS:

| OS | PATH |
| :- | :--- |
| Linux, MacOS | `$XDG_CONFIG_HOME/nvim`, `~/.config/nvim` |
| Windows (cmd)| `%localappdata%\nvim\` |
| Windows (powershell)| `$env:LOCALAPPDATA\nvim\` |

#### Recommended Step

Create your own copy of this repo using GitHub's
["Use this template"](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-repository-from-a-template)
button so that you have your own copy that you can modify, then install by
cloning your new repo to your machine using one of the commands below,
depending on your OS.

Alternatively, you can [fork](https://docs.github.com/en/get-started/quickstart/fork-a-repo)
this repo if you prefer an easy upstream sync path (e.g., keeping your config
on a separate branch and fast-forwarding `master` from upstream). See the
[discussion in #1740](https://github.com/nvim-lua/kickstart.nvim/issues/1740)
for the tradeoffs between the two approaches.

> [!NOTE]
> Your repo's URL will be something like this:
> `https://github.com/<your_github_username>/kickstart.nvim.git`

You likely want to remove `nvim-pack-lock.json` from your repo's `.gitignore`
file too - it's ignored in the kickstart repo to make maintenance easier, but
it's recommended to track it in version control (see `:help vim.pack-lockfile`).

#### Clone kickstart.nvim

> [!NOTE]
> If following the recommended step above (i.e., creating your own repo from
> the template or fork), replace `nvim-lua` with `<your_github_username>`
> in the commands below

<details><summary> Linux and Mac </summary>

```sh
git clone https://github.com/nvim-lua/kickstart.nvim.git "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim
```

</details>

<details><summary> Windows </summary>

If you're using `cmd.exe`:

```
git clone https://github.com/nvim-lua/kickstart.nvim.git "%localappdata%\nvim"
```

If you're using `powershell.exe`

```
git clone https://github.com/nvim-lua/kickstart.nvim.git "${env:LOCALAPPDATA}\nvim"
```

</details>

### Post Installation

Start Neovim

```sh
nvim
```

That's it! `vim.pack` will install all the plugins from your config. Use
`:lua vim.pack.update(nil, { offline = true })` to inspect plugin state and
`:lua vim.pack.update()` to fetch updates (`:write` applies updates, `:quit`
cancels them).

#### Read The Friendly Documentation

Read through the `init.lua` file in your configuration folder for more
information about extending and exploring Neovim. That also includes
examples of adding popularly requested plugins.

> [!NOTE]
> For more information about a particular plugin check its repository's documentation.


### Getting Started

[The Only Video You Need to Get Started with Neovim](https://youtu.be/m8C0Cq9Uv9o)

### Navigation

Long lines scroll sideways as the cursor moves past the edge of the window. In Normal mode, press `Space t l` to toggle line wrapping in the current window.

In Normal mode, `j` and `k` centre after moving by line, `Ctrl-d` and `Ctrl-u` centre after half-page moves, `n` and `N` reveal and centre search matches, and `Ctrl-o` and `Ctrl-i` centre after moving through the jumplist. Counts still work. The scroll margin remains `scrolloff=0`.

With an LSP attached, `grd` (definition), `gri` (implementation), `grt` (type definition) and `grr` (references) jump to and centre a single destination. For multiple destinations, Telescope fills the editor and shows the source preview above the full-width results when at least 20 rows are available. Press `Enter` to open and centre the selected location. The symbol pickers `gO` and `gW` also centre the selected symbol. `grD` centres a single declaration and opens quickfix for multiple declarations.

In Python, press `gri` on a protocol method call to see compatible implementations, including production adapters and test doubles that satisfy the protocol without inheriting from it.

With a language server that supports call hierarchy, `Space s i` searches incoming calls and `Space s o` searches outgoing calls. To see how `chat` reaches `C`, put the cursor on the definition of `C`, press `Space s i` and type `chat`. Select an intermediate caller and press `Enter` to open the line where it makes the call. [Telescope Hierarchy usage](https://github.com/jmacadie/telescope-hierarchy.nvim#usage)

The call hierarchy fills the editor and gives file paths the full width. The source preview sits above the call list when at least 20 rows are available. Press `Ctrl-g` on a result to see its file in NvimTree. Press `Ctrl-g` again in the tree to return to the same filter, expanded branches and selected call. Press `Enter` to open that call site in the original editor split. NvimTree can change its root to show the selected file.

`Ctrl-h/j/k/l` moves left/down/up/right between Neovim splits in Normal mode and in `:terminal`. At the edge of the editor, `vim-tmux-navigator` moves focus into the adjacent tmux pane. The same keys work from shell panes. At the outer edge, focus stays put.

Split dividers, including the NvimTree divider, use the same muted grey as line numbers.

`Space f f` formats in Normal and Visual modes. In Normal mode, `Space f y` copies the file path, line and column.

### File position

The status line shows the current line number. When the Git branch is visible, it appears by name, for example `dev`. In Normal mode, the mode label and search-count/line-number block have a muted grey background that matches the split dividers.

A small grey `▪` at the right edge tracks the cursor’s position in the active file. The square uses the line-number colour. Run `:lua MiniMap.toggle()` to hide or show it in the current tab.

### File-tree navigation

`Space e` toggles NvimTree.
The tree follows the active file.
If you resize the tree sidebar, it keeps your chosen width when you open a file.
Use `h` and `l` to open and close directories.
Press `g?` inside the tree to see all mappings.

NvimTree hides file and folder icons. Folder arrows show which directories are expanded, and the `monochrome` theme retains coloured Git status icons and filenames.

### Symbol outline

`Space o` toggles Aerial’s outline at the far right and keeps focus in the code when opening it. The outline uses 30 columns when space permits and follows the active editing split. As you move through code, Aerial expands the enclosing symbol and its parents. For example, moving into a method inside a collapsed class reveals the method while other classes stay folded. Inside the outline, `h` collapses a node, `l` expands it and `Enter` jumps to the declaration. Use `gO` for a fuzzy search of the current file’s symbols when its language server supports document symbols.

### Netrw navigation

The existing netrw mappings remain available when using netrw directly. In tree view, `Enter` expands or collapses the directory under the cursor; `h` collapses the directory containing the cursor and selects that directory's row. The displayed root cannot be collapsed: use `-` to browse its parent.

The `h` mapping is installed for every netrw buffer. `Space n h` edits netrw's hidden-file patterns; registering that alternative before netrw opens prevents netrw's default `Ctrl-H` mapping from conflicting with window navigation.

Run the isolated navigation regression check from the repository root:

```sh
nvim --headless -u NONE -i NONE -l nvim/tests/netrw.lua
```

### Diagnostics

`Space t d` toggles diagnostic display across all buffers, including warnings and errors from linters and language servers. The shortcut appears in Which-key under **Toggle** as **Toggle Diagnostics**. Press it again to restore the diagnostics; linters and language servers keep running. The mapping uses Neovim's built-in [`vim.diagnostic.enable()`](https://neovim.io/doc/user/diagnostic/#vim.diagnostic.enable()) toggle example (`:help vim.diagnostic.enable()`).

### Git commit graph

`Space g t` or `:GitLog` shows the latest 200 commits across all refs in Fugitive. Use `:GitLog 20` to show the latest 20.

```text
* 4m   almon7 · 0b47246 [HEAD -> main] · fix(nvim): let Space f y wait for the final key
* 4m   almon7 · d03dfd5 · feat(terminal): use Ctrl-h/j/k/l to navigate Neovim and tmux
```

Put the cursor on a hash and press `Enter` to inspect the commit.
`gq` closes the log.
Lines do not wrap, so use Neovim's normal horizontal scrolling (`zh` / `zl`) for long rows.

### Autosave

[`custom/autosave.lua`](lua/custom/autosave.lua) extends `autowriteall` to save files when leaving a buffer or window, including Diffview, and all modified, loaded files on `FocusLost`.
The added saves skip unnamed or read-only files and special buffers such as terminals, plugin panels and Git index views.
Normal write hooks run, and failures are reported. `:set noautowriteall` disables automatic writes.

Quit commands retain Neovim's native handling, including `:q!` and `:qa!`; forced quit cannot undo earlier autosaves.

### Diffview appearance

Diffview uses `·` for filler rows where one side has no matching line, keeping the diff panes aligned with quieter markers. The dots use the comment grey with Neovim's `dim` text attribute. The setting applies only to Diffview windows.

Added comments and documentation strings, including Python docstrings, use dark green (`#52773d`); deleted comments and docstrings use dark red (`#9b4a59`). Code keeps the brighter diff colours, and unchanged comments and docstrings stay grey. Tree-sitter identifies the comment and docstring ranges, so the language's parser and highlight queries must be available. The colours apply only in two-pane Diffview comparisons and update when files change or scroll; normal editing windows keep their existing appearance.

Run the rendering and lifecycle regression check with the configured Diffview and Tree-sitter plugins and the Python parser installed:

```sh
python3 nvim/tests/diffview_comments.py
```

### Language-server reference highlights

Pause on a symbol for 250 ms to underline its references in the current file.
This requires an LSP supporting document highlights. See `:help vim.lsp.buf.document_highlight()`.

### FAQ

* What should I do if I already have a pre-existing Neovim configuration?
  * You should back it up and then delete all associated files.
  * This includes your existing init.lua and the Neovim files in `~/.local`
    which can be deleted with `rm -rf ~/.local/share/nvim/`
* Can I keep my existing configuration in parallel to kickstart?
  * Yes! You can use [NVIM_APPNAME](https://neovim.io/doc/user/starting.html#%24NVIM_APPNAME)`=nvim-NAME`
    to maintain multiple configurations. For example, you can install the kickstart
    configuration in `~/.config/nvim-kickstart` and create an alias:
    ```
    alias nvim-kickstart='NVIM_APPNAME="nvim-kickstart" nvim'
    ```
    When you run Neovim using `nvim-kickstart` alias it will use the alternative
    config directory and the matching local directory
    `~/.local/share/nvim-kickstart`. You can apply this approach to any Neovim
    distribution that you would like to try out.
* What if I want to "uninstall" this configuration:
  * Remove your config directory and local data directory (for example,
    `~/.config/nvim` and `~/.local/share/nvim`).
* Why is the kickstart `init.lua` a single file? Wouldn't it make sense to split it into multiple files?
  * The main purpose of kickstart is to serve as a teaching tool and a reference
    configuration that someone can easily use to `git clone` as a basis for their own.
    As you progress in learning Neovim and Lua, you might consider splitting `init.lua`
    into smaller parts. A fork of kickstart that does this while maintaining the
    same functionality is available here:
    * [kickstart-modular.nvim](https://github.com/dam9000/kickstart-modular.nvim)
  * Discussions on this topic can be found here:
    * [Restructure the configuration](https://github.com/nvim-lua/kickstart.nvim/issues/218)
    * [Reorganize init.lua into a multi-file setup](https://github.com/nvim-lua/kickstart.nvim/pull/473)

### Install Recipes

Below you can find OS specific install instructions for Neovim and dependencies.

After installing all the dependencies continue with the [Install Kickstart](#install-kickstart) step.

#### Windows Installation

<details><summary>Windows with Microsoft C++ Build Tools and CMake</summary>
Kickstart's default config is make-only for `telescope-fzf-native.nvim`.
If `make` is unavailable, the plugin is skipped.

Recommended: install `make` (see the chocolatey section below).

If you want a CMake-only setup, customize `init.lua` in two places:

1. Include `telescope-fzf-native.nvim` when `cmake` is available:

```lua
if vim.fn.executable 'make' == 1 or vim.fn.executable 'cmake' == 1 then
  table.insert(plugins, gh 'nvim-telescope/telescope-fzf-native.nvim')
end
```

2. In the `PackChanged` hook, use CMake when `make` is unavailable:

```lua
if name == 'telescope-fzf-native.nvim' then
  if vim.fn.executable 'make' == 1 then
    run_build(name, { 'make' }, ev.data.path)
  elseif vim.fn.executable 'cmake' == 1 then
    run_build(name, { 'cmake', '-S.', '-Bbuild', '-DCMAKE_BUILD_TYPE=Release' }, ev.data.path)
    run_build(name, { 'cmake', '--build', 'build', '--config', 'Release', '--target', 'install' }, ev.data.path)
  end
  return
end
```

See `telescope-fzf-native` documentation for [build details](https://github.com/nvim-telescope/telescope-fzf-native.nvim#installation).
</details>
<details><summary>Windows with gcc/make using chocolatey</summary>
Alternatively, one can install gcc and make which don't require changing the config,
the easiest way is to use choco:

1. install [chocolatey](https://chocolatey.org/install)
either follow the instructions on the page or use winget,
run in cmd as **admin**:
```
winget install --accept-source-agreements chocolatey.chocolatey
```

2. install all requirements using choco, exit the previous cmd and
open a new one so that choco path is set, and run in cmd as **admin**:
```
choco install -y neovim git ripgrep wget fd unzip gzip mingw make tree-sitter
```
</details>
<details><summary>WSL (Windows Subsystem for Linux)</summary>

```
wsl --install
wsl
sudo add-apt-repository ppa:neovim-ppa/unstable -y
sudo apt update
sudo apt install make gcc ripgrep fd-find tree-sitter-cli unzip git xclip neovim
```
</details>

#### Linux Install
<details><summary>Ubuntu Install Steps</summary>

```
sudo add-apt-repository ppa:neovim-ppa/unstable -y
sudo apt update
sudo apt install make gcc ripgrep fd-find tree-sitter-cli unzip git xclip neovim
```
</details>
<details><summary>Debian Install Steps</summary>

```
sudo apt update
sudo apt install make gcc ripgrep fd-find tree-sitter-cli unzip git xclip curl

# Now we install nvim
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo mkdir -p /opt/nvim-linux-x86_64
sudo chmod a+rX /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz

# make it available in /usr/local/bin, distro installs to /usr/bin
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/
```
</details>
<details><summary>Fedora Install Steps</summary>

```
sudo dnf install -y gcc make git ripgrep fd-find tree-sitter-cli unzip neovim
```
</details>

<details><summary>Arch Install Steps</summary>

```
sudo pacman -S --noconfirm --needed gcc make git ripgrep fd tree-sitter-cli unzip neovim
```
</details>

<details><summary>Alpine Install Steps</summary>

> [!CAUTION]
> Neovim works fine on Alpine, but some tooling appears incompatible with musl
> (lua-language-server, etc., check `:Mason` or `:MasonLog`).
> Quickfix Lua-LSP-Support: `:%s/lua_ls/emmylua_ls`

```shell
sudo apk add gcc make git fd ripgrep tree-sitter-cli unzip bash gzip curl musl-dev neovim-doc neovim
```

</details>

### Alternative neovim installation methods

For some systems it is not unexpected that the [package manager installation
method](https://github.com/neovim/neovim/blob/master/INSTALL.md#install-from-package)
recommended by neovim is significantly behind. If that is the case for you,
pick one of the following methods that are known to deliver fresh neovim versions very quickly.
They have been picked for their popularity and because they make installing and updating
neovim to the latest versions easy. You can also find more detail about the
available methods being discussed
[here](https://github.com/nvim-lua/kickstart.nvim/issues/1583).


<details><summary>Bob</summary>

[Bob](https://github.com/MordechaiHadad/bob) is a Neovim version manager for
all platforms. Simply install
[rustup](https://rust-lang.github.io/rustup/installation/other.html),
and run the following commands:

```bash
rustup default stable
rustup update stable
cargo install bob-nvim
bob use stable
```

</details>

<details><summary>Homebrew</summary>

[Homebrew](https://brew.sh) is a package manager popular on Mac and Linux.
Simply install using [`brew install`](https://formulae.brew.sh/formula/neovim).

</details>

<details><summary>Flatpak</summary>

Flatpak is a package manager for applications that allows developers to package their applications
just once to make it available on all Linux systems. Simply [install flatpak](https://flatpak.org/setup/)
and setup [flathub](https://flathub.org/setup) to [install neovim](https://flathub.org/apps/io.neovim.nvim).

</details>

<details><summary>asdf and mise-en-place</summary>

[asdf](https://asdf-vm.com/) and [mise](https://mise.jdx.dev/) are tool version managers,
mostly aimed towards project-specific tool versioning. However both support managing tools
globally in the user-space as well:

<details><summary>mise</summary>

[Install mise](https://mise.jdx.dev/getting-started.html), then run:

```bash
mise plugins install neovim
mise use neovim@stable
```

</details>

<details><summary>asdf</summary>

[Install asdf](https://asdf-vm.com/guide/getting-started.html), then run:

```bash
asdf plugin add neovim
asdf install neovim stable
asdf set neovim stable --home
asdf reshim neovim
```

</details>

</details>

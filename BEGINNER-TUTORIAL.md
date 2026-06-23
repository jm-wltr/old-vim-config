# Beginner Neovim Setup

This setup is meant to feel simple and close to a modern Neovim starter config.

## First 5 things to learn

1. Press `Space` to start most shortcuts. That is your leader key.
2. Press `jk` in insert mode to leave insert mode.
3. Press `Space e` to open the file explorer.
4. Press `Space f f` to find files.
5. Press `Space f g` to search text in your project with `ripgrep`.

## The modes

- Normal mode: moving around, deleting, yanking, opening files, running shortcuts.
- Insert mode: typing text.
- Visual mode: selecting text.

If you are lost, press `Esc` or `jk` to get back to normal mode.

## Basic movement

- `h` left
- `j` down
- `k` up
- `l` right
- `Ctrl-h/j/k/l` move between windows

## Opening and finding files

- `Space e` toggle the file explorer
- `Space f f` fuzzy find files
- `Space f g` search inside files
- `Space f b` switch buffers
- `Space f h` search Neovim help
- `Space c m` open Mason, which manages language servers

## Saving and quitting

- `Space w` save
- `Space q` quit the current window

## Useful code shortcuts

- `gd` go to definition
- `gr` go to references
- `K` hover documentation
- `Space c r` rename symbol
- `Space c a` code action
- `Space c d` show diagnostics for the current line

## Completion

- `Tab` and `Shift-Tab` move through suggestions
- `Enter` accepts the current suggestion
- `Ctrl-Space` opens the completion menu manually

## Good beginner habit

Stay in normal mode more than you think. Type text in insert mode, but do navigation and commands from normal mode.

## First launch note

The first time you open Neovim normally, plugin setup may take a moment. If Mason starts installing `lua_ls`, let it finish.

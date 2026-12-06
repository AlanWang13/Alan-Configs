# Shell and tmux configs

This repository lives at `~/Repos/Alan-Configs`. Its config files are the source
for symlinks in the home directory. Use `repos` to change to `~/Repos`.
Keep each config in one file, organized by labeled sections.

| File | Purpose |
| --- | --- |
| `.bashrc` | Interactive Bash environment, history, aliases, and prompt |
| `.inputrc` | Readline settings, including the terminal bell |
| `.tmux.conf` | tmux options, keybindings, clipboard, and status bar |

Edit either the repository files or their home-directory symlinks.
`~/.bash_profile` is a regular file in the home directory, outside this repository.
It loads `~/.bashrc`, then initializes Conda/mamba. Conda and mamba manage their
marked initialization blocks in that home-directory file.

Apply Bash edits with `source ~/.bashrc` (or `refresh`).
Apply Readline edits with `bind -f ~/.inputrc`.
Apply tmux edits to a running server with `tmux source-file ~/.tmux.conf`.
Open a new terminal for changes to login initialization.

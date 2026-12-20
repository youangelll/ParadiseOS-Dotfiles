# ParadiseOS: small things for fish (installed by install.sh; fish reads every file in conf.d,
# so your own config.fish stays yours). paradise-realm.fish next to it is written by ParadiseOS
# itself (the terminal in underworld).

# the installer's helpers and ParadiseOS's `paradise` command live here
fish_add_path -g $HOME/.local/bin

status is-interactive; or exit

# n — the editor (Neovim with LazyVim: .config/nvim)
alias n nvim

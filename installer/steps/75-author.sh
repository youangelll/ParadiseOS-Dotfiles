# shellcheck shell=bash
# ParadiseOS installer — sourced by install.sh in name order (see installer/README.md)

# ── The author's tools (optional) ───────────────────────────────────────────

# Only the author of ParadiseOS has use for this: when the GitHub account logged in through gh
# can see the author's private repository, the chapter editor (and the owner's Dotfiles
# tools) are fetched into the shell's owner/ folder (scripts/author-tools.sh). GitHub
# decides — the repository is private; for everyone else nothing is fetched and nothing
# changes. ParadiseOS keeps no token: gh keeps its own login, with its usual permissions.
offer_author_tools() {
  [[ "$DESKTOP_SHELL" == paradise ]] || return 0
  local script="$HOME_DIR/.config/quickshell/paradise/scripts/author-tools.sh" want="${GITHUB_LOGIN:-}"
  [[ -f "$script" ]] || return 0
  # only the author needs it (a private repository): never asked, GITHUB_LOGIN=1 or
  # `paradise author login` later
  [[ "$want" == 1 ]] || return 0
  if ! command -v gh >/dev/null 2>&1; then
    warn "$(_ 'gh (github-cli) is not installed: install it, then run `paradise author login`' \
              'gh (github-cli) не установлен: поставьте его и выполните `paradise author login`')"
    return 0
  fi
  if ! gh auth status >/dev/null 2>&1; then
    if ! ((INTERACTIVE)); then
      warn "$(_ 'No gh login, and no terminal to log in: `paradise author login` later' \
                'gh не залогинен, а войти без терминала нельзя: позже `paradise author login`')"
      return 0
    fi
    gh auth login --hostname github.com --git-protocol https --web ||
      { warn "$(_ 'GitHub login did not finish' 'Вход в GitHub не завершился')"; return 0; }
  fi
  sh "$script" fetch || true
}

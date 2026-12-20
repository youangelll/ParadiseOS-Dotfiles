#!/bin/sh
# ParadiseOS minimize hook: build it and give it to the session's apps (see paradise-minimize.c).
#   - ~/.local/lib/paradise/{lib,lib32}/libparadise-minimize.so      (build.sh)
#   - paradise.service drop-in: the shell and what it starts         (Environment=, $LIB literal)
#   - ~/.config/niri/cfg/paradise-minimize.kdl + include: what niri starts
#   - systemd's user manager now (services/Minimize.qml does it each login): D-Bus-started apps
# Apps running already get it when they start again. uninstall: install.sh --remove (the dotfiles'
# install.sh, which puts it in for everyone, then leaves it out)
set -e
here=$(dirname "$0")
lib='$LIB'
pre="$HOME/.local/lib/paradise/$lib/libparadise-minimize.so"
dropin="$HOME/.config/systemd/user/paradise.service.d/50-minimize-hook.conf"
kdl="$HOME/.config/niri/cfg/paradise-minimize.kdl"
conf="$HOME/.config/niri/config.kdl"
if [ "${1:-}" = --remove ]; then
    rm -f "$dropin" "$kdl"
    # the dotfiles' install.sh builds it for everyone: this file tells it to stay away
    mkdir -p "$HOME/.config/paradise" && : > "$HOME/.config/paradise/minimize-hook.off"
    [ -f "$conf" ] && sed -i '/paradise-minimize.kdl/d; /extras\/minimize-hook/d' "$conf"
    systemctl --user unset-environment LD_PRELOAD 2>/dev/null || true
    systemctl --user daemon-reload
    echo "removed (the libraries stay in ~/.local/lib/paradise)"
    exit 0
fi
"$here/build.sh"
rm -f "$HOME/.config/paradise/minimize-hook.off"
mkdir -p "$(dirname "$dropin")" "$(dirname "$kdl")"
cat > "$dropin" <<UNIT
# ParadiseOS minimize hook (extras/minimize-hook): the windows' own minimize buttons go to ParadiseOS.
# \$LIB is ld.so's (lib / lib32): systemd doesn't expand \$ in Environment=.
[Service]
Environment="LD_PRELOAD=$pre"
UNIT
cat > "$kdl" <<KDL
// ParadiseOS minimize hook (extras/minimize-hook): apps niri starts get the preload.
environment {
    LD_PRELOAD "$pre"
}
KDL
if [ -f "$conf" ] && ! grep -q 'paradise-minimize.kdl' "$conf"; then
    cp "$conf" "$conf.bak-paradise-minimize"
    printf '\n// ParadiseOS: the windows'"'"' own minimize buttons go to ParadiseOS (extras/minimize-hook)\ninclude "./cfg/paradise-minimize.kdl"\n' >> "$conf"
fi
systemctl --user daemon-reload
systemctl --user set-environment "LD_PRELOAD=$pre"
echo "installed; restart the shell (paradise restart) and the apps"

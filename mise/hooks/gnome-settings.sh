#!/usr/bin/env sh
#
# Apply GNOME and Ptyxis settings. Lists, such as the dash and custom
# shortcuts, are replaced rather than merged.

set -eu

# Without a session bus, gsettings exits 0 and saves nothing.
if ! gdbus call --session --dest org.freedesktop.DBus --object-path /org/freedesktop/DBus \
  --method org.freedesktop.DBus.Peer.Ping >/dev/null; then
  echo "GNOME settings need a D-Bus session bus. Run this from an SSH or desktop login." >&2
  exit 1
fi

gsettings set org.gnome.desktop.input-sources xkb-options "['caps:escape']"
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.shell favorite-apps "[
  'org.mozilla.firefox.desktop', 'org.gnome.Ptyxis.desktop', 'org.gnome.Calendar.desktop',
  'org.gnome.Nautilus.desktop', 'org.gnome.Software.desktop', 'org.gnome.TextEditor.desktop',
  'org.gnome.Calculator.desktop', 'org.gnome.Settings.desktop'
]"

media_keys=org.gnome.settings-daemon.plugins.media-keys
terminal=/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/
gsettings set "$media_keys" custom-keybindings "['$terminal']"
gsettings set "$media_keys.custom-keybinding:$terminal" name Terminal
gsettings set "$media_keys.custom-keybinding:$terminal" command 'ptyxis --new-window'
gsettings set "$media_keys.custom-keybinding:$terminal" binding '<Control><Alt>t'

gsettings set org.gnome.Ptyxis audible-bell false
gsettings set org.gnome.Ptyxis visual-bell false
gsettings set org.gnome.Ptyxis restore-session false
gsettings set org.gnome.Ptyxis scrollbar-policy never
gsettings set org.gnome.Ptyxis use-system-font false
gsettings set org.gnome.Ptyxis font-name 'Monaspace Neon 14'

# Ptyxis creates a default profile on first launch. Do the same if it hasn't run.
uuid=$(gsettings get org.gnome.Ptyxis default-profile-uuid | tr -d "'")
if [ -z "$uuid" ]; then
  uuid=$(tr -d - </proc/sys/kernel/random/uuid)
  gsettings set org.gnome.Ptyxis profile-uuids "['$uuid']"
  gsettings set org.gnome.Ptyxis default-profile-uuid "$uuid"
fi
profile=org.gnome.Ptyxis.Profile:/org/gnome/Ptyxis/Profiles/$uuid/
gsettings set "$profile" palette Gruvbox
gsettings set "$profile" scrollback-lines 500000

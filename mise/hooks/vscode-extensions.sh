#!/usr/bin/env sh
#
# Install VS Code extensions. ms-python.python also installs Pylance, Python
# Debugger, and Python Environments.

set -eu

# Telemetry stays on until the dotfiles step deploys settings.json.
code --disable-telemetry \
  --install-extension esbenp.prettier-vscode \
  --install-extension gleam.gleam \
  --install-extension jdinhlife.gruvbox \
  --install-extension ms-python.python \
  --install-extension rust-lang.rust-analyzer \
  --install-extension tamasfe.even-better-toml \
  --install-extension thenuprojectcontributors.vscode-nushell-lang \
  --install-extension usernamehw.errorlens \
  --install-extension vscodevim.vim

#!/usr/bin/env sh
#
# Install the Vim plugins that ~/.vimrc lists. Vundle skips installed plugins,
# so reruns are quick and offline.

set -eu

# mise dot apply can run before bootstrap has installed vim or cloned Vundle.
if ! command -v vim >/dev/null || [ ! -d "$HOME/.vim/bundle/Vundle.vim" ]; then
  echo "Skipped Vim plugins: vim or Vundle isn't installed yet." >&2
  exit 0
fi

# Fail instead of prompting for a password when a plugin's repository is gone.
export GIT_TERMINAL_PROMPT=0

# silent! hides .vimrc's gruvbox error until gruvbox is installed. Vundle
# doesn't fail Vim when a clone fails, so check for missing plugins instead.
if ! vim -E -s -u NONE -i NONE \
  +'silent! source ~/.vimrc' \
  +PluginInstall \
  +'if !empty(filter(copy(g:vundle#bundles), "!isdirectory(v:val.path())")) | cquit | endif' \
  +qall </dev/null >/dev/null; then
  echo "Some Vim plugins didn't install. Run :PluginInstall in Vim to see why." >&2
  exit 1
fi

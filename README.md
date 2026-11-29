# dotfiles

The meticulously groomed configuration files that keep me from flipping a table
after logging in.

These dotfiles are licensed under the [ISC License][ISC License]. If you find
something you like please feel free to use it and share it with others.

## Installation

On a fresh Fedora install, run `sudo dnf upgrade --refresh` and reboot first.

Then install [mise][mise] and bootstrap:

```sh
curl https://mise.run | sh
git clone https://github.com/reillysiemens/dotfiles.git
cd dotfiles
mise trust
mise -E base,desktop,multimedia,nvidia,dotfiles,user bootstrap
```

Each `-E` module is a `mise/config.<module>.toml`. Leave out any that don't
apply, and add `--dry-run` to preview.

[ISC License]: https://raw.githubusercontent.com/reillysiemens/dotfiles/master/LICENSE
[mise]: https://mise.jdx.dev

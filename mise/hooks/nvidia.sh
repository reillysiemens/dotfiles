#!/usr/bin/env sh
#
# Check the akmods key under Secure Boot, then enable RPM Fusion Free and
# Nonfree.
#
# akmod-nvidia builds and signs the kmod right after it installs, so under
# Secure Boot the akmods key must already be enrolled. This check is skipped
# once akmod-nvidia is installed.
#
# Invoked by the pre-packages hook in mise/config.nvidia.toml.

set -eu

if ! rpm -q --quiet akmod-nvidia; then
  cert=/etc/pki/akmods/certs/public_key.der
  state=$(mokutil --sb-state)
  case $state in
    "SecureBoot disabled"*) ;;
    "SecureBoot enabled"*)
      # mokutil 0.7.2 exits 1 for an enrolled key, so compare its message instead.
      enrollment=$(sudo mokutil --test-key "$cert" 2>&1) || true
      if [ "$enrollment" != "$cert is already enrolled" ] ||
        ! sudo test -s /etc/pki/akmods/private/private_key.priv; then
        echo "Secure Boot is on, but the akmods key is missing or not enrolled." >&2
        echo "See https://rpmfusion.org/Howto/Secure%20Boot" >&2
        exit 1
      fi
      ;;
    *)
      echo "Unrecognized Secure Boot state: $state" >&2
      exit 1
      ;;
  esac
fi
if ! rpm -q --quiet rpmfusion-free-release rpmfusion-nonfree-release; then
  fedora=$(rpm -E %fedora)
  free=https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$fedora.noarch.rpm
  nonfree=https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$fedora.noarch.rpm
  sudo dnf install "$free" "$nonfree"
fi

#!/usr/bin/env sh
#
# Enable RPM Fusion Free, then swap in ffmpeg and libheif-ffmpeg.
#
# Invoked by the pre-packages hook in mise/config.multimedia.toml.

set -eu

if ! rpm -q --quiet rpmfusion-free-release; then
  sudo dnf install "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm"
fi
if ! rpm -q --quiet ffmpeg; then
  sudo dnf swap ffmpeg-free ffmpeg --allowerasing
fi
if rpm -q --quiet libheif-freeworld; then
  sudo dnf swap libheif-freeworld libheif-ffmpeg
fi

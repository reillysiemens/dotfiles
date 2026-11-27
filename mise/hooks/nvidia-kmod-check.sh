#!/usr/bin/env sh
#
# Warn if the NVIDIA kmod isn't built for the newest kernel yet. Fedora boots
# the newest kernel by default. A failing hook stops the run, so we only warn.

set -eu

if ! rpm -q --quiet kernel-core; then
  echo "No kernel-core is installed, so the NVIDIA kmod wasn't checked." >&2
  exit 0
fi
kernel=$(rpm -q --qf '%{VERSION}-%{RELEASE}.%{ARCH}\n' kernel-core | sort -V | tail -n 1)
if ! modinfo -F version -k "$kernel" nvidia >/dev/null 2>&1; then
  echo "Don't reboot yet: the NVIDIA kmod isn't built for kernel $kernel." >&2
  echo "akmods builds it in the background after install, which can take a few minutes." >&2
  echo "Wait until this prints a version: modinfo -F version -k $kernel nvidia" >&2
  echo "If it never does, check /var/log/akmods/akmods.log" >&2
fi

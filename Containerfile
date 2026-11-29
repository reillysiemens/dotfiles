# A throwaway, non-graphical Fedora 44 for running the mise bootstrap by hand. The
# user is fedora, password fedora. From the repository root:
#
#   podman build -t dotfiles .
#   podman run --rm -it --userns=keep-id --security-opt label=disable \
#     -v "$PWD:/dotfiles:ro" dotfiles
#
# keep-id makes the mounted checkout fedora's, so Git trusts it. label=disable reads
# it without relabeling it for SELinux.

FROM registry.fedoraproject.org/fedora:44

# Fedora Workstation ships these; the container image doesn't.
RUN dnf install -y git util-linux && dnf clean all

RUN useradd --groups wheel fedora && echo fedora:fedora | chpasswd

USER fedora
WORKDIR /home/fedora

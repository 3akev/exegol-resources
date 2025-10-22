#!/bin/bash
set -e

# This script will be executed on the first startup of each new container with the "my-resources" feature enabled.
# Arbitrary code can be added in this file, in order to customize Exegol (dependency installation, configuration file copy, etc).
# It is strongly advised **not** to overwrite the configuration files provided by exegol (e.g. /root/.zshrc, /opt/.exegol_aliases, ...), official updates will not be applied otherwise.

# Exegol also features a set of supported customization a user can make.
# The /opt/supported_setups.md file lists the supported configurations that can be made easily.

# create user for binaryninja
useradd user --uid 1000 --gid 1000 --shell '/bin/zsh' --create-home

mkdir -p /workspace/downloads
ln -s /workspace/downloads ~/Downloads

rm -rf ~/.config/nvim
ln -s /opt/my-resources/setup/nvim ~/.config/nvim
ln -s /opt/my-resources/setup/helix ~/.config/helix
ln -s /opt/my-resources/setup/kitty ~/.config/kitty
ln -s /opt/my-resources/setup/lf ~/.config/lf
mkdir -p ~/.ghidra/
mkdir -p /opt/my-resources/setup/ghidra
ln -s /opt/my-resources/setup/ghidra ~/.ghidra/.ghidra_11.0.3_PUBLIC
ln -s /opt/my-resources/local/share/nvim ~/.local/share/nvim

mkdir -p /opt/my-resources/local/pyenv/versions/3.11.11
rm -rf /root/.pyenv/versions/3.11.11
ln -s /opt/my-resources/local/pyenv/versions/3.11.11 /root/.pyenv/versions/3.11.11

# fix for binaryninja
# rvm=1000
chown root:rvm /tmp
chmod g=rwx /tmp

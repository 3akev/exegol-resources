# Exegol my-resources config

This is my personal config, provided as-is in the hopes it may be useful. It
features (among other things) :

- Kitty integration
- Binaryninja
- Shared Neovim config (to avoid installing fresh each container)
- Shared python version (to avoid installing the same packages each time)
- A few useful terminal tools (lf, fd, rg, pistol)

I try to avoid installing things through the built-in apt or `requirements.txt`
in order to improve startup time of new containers.

This is by no means a clone-and-forget config: you'll probably need to go
through everything and customize it to your liking, or simply take out parts
you like and incorporate them into your own config.

## Workflow

I use Exegol through rofi to run containers, using this command:

```sh
#!/usr/bin/env bash
rofi \
 -show exegol \
 -theme "$HOME"/.config/rofi/config/launcher.rasi \
 -modes "exegol:exegol_kitty"
```

You'll find `launcher.rasi` in `assets`, and the script
`exegol_kitty` in `hostbin`, which should be added to the host's PATH.

Selecting a container or typing a new name will execute kitty in the container.

## Notes

- See the script `opt/download_progs.sh`, used to download many
programs, including kitty.

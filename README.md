# m913-ctl Nix Flake

This repository provides a Nix flake for [m913-ctl](https://github.com/Qehbr/m913-ctl), a Linux configuration tool for the [Redragon M913 Impact Elite](https://redragonshop.com/products/m913) wireless mouse. It includes the necessary udev rules so the tool can communicate with the mouse correctly in both wired and wireless modes.

## Usage

You can run the package directly using `nix run`:

```bash
nix run github:<your-username>/m913-ctl-flake

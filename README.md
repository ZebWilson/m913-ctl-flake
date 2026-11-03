# m913-ctl Nix Flake

This repository provides a Nix flake for [m913-ctl](https://github.com/Qehbr/m913-ctl), a Linux configuration tool for the [Redragon M913 Impact Elite](https://redragonshop.com/products/m913) wireless mouse. It includes the necessary udev rules so the tool can communicate with the mouse correctly in both wired and wireless modes.

## Usage

### 1. Temporary Execution (nix run)

You can run the package directly without installing it. However, because `nix run` is ephemeral and cannot install the required system-level udev rules, you **must** run it with `sudo` so the program has the temporary permissions needed to communicate with the USB mouse.

Any runtime parameters or flags for `m913-ctl` can be forwarded after `--`:

```bash
# View help and available parameters
sudo nix run github:ZebWilson/m913-ctl-flake -- --help

# Apply a configuration file (e.g. INI config)
sudo nix run github:ZebWilson/m913-ctl-flake -- --config /path/to/m913_config.ini
```

> **Note:** Because the mouse stores profiles directly in its onboard memory, you can use this one-shot execution method with your `.ini` config file to program your profiles. Once applied, your settings persist on the hardware without needing any background daemon.

### 2. Permanent Installation (NixOS Flakes)

The recommended way to use this tool on NixOS is to install it via your system configuration. We provide a NixOS module that automatically adds the executable to your environment **and** applies the required udev rules. 

Add the flake to your `flake.nix` inputs and import the module into your system configuration:

```nix
{
  inputs = {
    m913-ctl.url = "github:ZebWilson/m913-ctl-flake";
  };

  outputs = { self, nixpkgs, m913-ctl, ... }: {
    # change `yourhostname` to your actual hostname
    nixosConfigurations."your-hostname" = nixpkgs.lib.nixosSystem {
    # change to your system
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        # This module handles the package installation and udev rules
        m913-ctl.nixosModules.default
      ];
    };
  };
}
```

## Security Note: Udev Rules

Instead of using the overly permissive `MODE="0666"` (which grants read/write access to *every* user and background service on the system), this flake's udev rules use `TAG+="uaccess"`. This is the modern, secure standard in Linux—it dynamically and securely grants access only to the human user who is currently physically logged into the local seat/console.
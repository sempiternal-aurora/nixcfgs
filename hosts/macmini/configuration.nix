# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).
args@{
  inputs,
  lib,
  pkgs,
  vars,
  config,
  ...
}:
{
  imports = [
    # Include the results of the hardware scan.
    # You will need to generate a hardware configuration with hardware by running
    # > sudo nixos-generate-config
    # and copying the result from /etc/nixos
    ./hardware-configuration.nix
    ../../modules/nixos
  ];

  _module.args.vars = import (
    pkgs.requireFile {
      name = "macmini-vars.nix";
      hashMode = "flat";
      hash = "sha256-6FLRWrK2ArMV2ebg3Ld8LWjhcTaQ9PD+dIHHB49ZTvE=";
      message = ''
        Add the file to the store:
        $ nix store add --mode flat macmini-vars.nix
        Get the hash:
        $ nix hash file --type sha256 macmini-vars.nix
      '';
      meta.license = lib.licenses.free;
    }
  );

  admin-user = {
    enable = true;
    userName = vars.adminUser;
    homeManager = import ./home.nix (args // { userName = vars.adminUser; });
  };

  local-user = {
    enable = true;
    userName = vars.localUser;
    homeManager = import ./home.nix (args // { userName = vars.localUser; });
    sshKeys = vars.localUserSSHKeys;
  };

  services.hydra-builder = {
    enable = true;
    queueRunnerAddr = vars.hydraQueueRunnerAddr;
    settings.maxJobs = 1;
  };

  # Allow unfree licences for some packages
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ ];

  mine = {
    keyboard = {
      enable = true;
      caps2esc = true;
    };
    ly.enable = true;
    sway = {
      enable = true;
      fx = true;
    };
    audio.enable = true;
    asahi = {
      enable = true;
      kpep.enable = false;
    };
    steam.enable = false;
    lutris.enable = false;
    itch.enable = false;
    prism.enable = false;
    media.enable = false;
    networking = {
      enable = true;
      iwdBackend = false;
      tailscale.enable = true;
      globalprotect.enable = false;
      bluetooth.enable = true;
      kapla.enable = false;
    };
    printing.enable = false;
    brillo.enable = false;
    udisks2.enable = true;
    usbhotspot.enable = false;
    yazi.enable = true;
    uutils.enable = false;
    docs.enable = false;
  };

  zramSwap = {
    enable = true;
    priority = 2;
  };
  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 16 * 1024;
      priority = 1;
    }
  ];

  nix = {
    gc = {
      automatic = true;
      dates = "sunday";
      options = "--delete-older-than 10d";
    };
    settings = {
      auto-optimise-store = true;
      sandbox = true;
      trusted-users = [
        "root"
        vars.adminUser
      ];
    };
  };
  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  #system.copySystemConfiguration = true; # Unavailable with flakes

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?
}

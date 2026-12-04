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
    inputs.home-manager.darwinModules.default
    ../../modules/nix-darwin
  ];

  # Necessary for using flakes on this system.
  nix = {
    settings = {
      sandbox = "relaxed";
      trusted-users = [
        "@admin"
        "root"
        vars.adminUser
      ];
    };
    extraOptions = ''
      keep-outputs = true
      keep-derivations = true
    '';
  };

  mine = {
    linux-builder = {
      enable = true;
      maxJobs = 6;
      cores = 16;
    };
    keyboard = {
      enable = true;
      caps2esc = true;
    };
    _1password.enable = true;
    firefox.enable = false;
    yazi.enable = true;
    discord.enable = false;
    element.enable = false;
    zoom.enable = false;
    ghostty.enable = false;
    teams.enable = false;
    tailscale.enable = true;
  };

  admin-user = {
    enable = true;
    userName = vars.adminUser;
    homeManager = import ./home.nix (args // { userName = vars.adminUser; });
  };

  environment.systemPackages = [ pkgs.nixos-rebuild ];

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "1password"
      "1password-cli"
      "1password-gui"
      "discord"
      "teams"
      "zoom"
    ];
}

final: prev: {
  afp = final.callPackage ./afp/package.nix { };
  apmc = final.callPackage ./apmc/package.nix { };
  asahi-fix27 = final.callPackage ./asahi-fix27/package.nix { };
  kisd = final.callPackage ./kisd/package.nix { };
  macvdmtool = final.callPackage ./macvdmtool/package.nix { };
  petro_bot = final.callPackage ./petro_bot/package.nix { };
  tuxvdmtool = final.callPackage ./tuxvdmtool/package.nix { };
}

final: prev: {
  afp = final.callPackage ./afp/package.nix { };
  apmc = final.callPackage ./apmc/package.nix { };
  macvdmtool = final.callPackage ./macvdmtool/package.nix { };
  petro_bot = final.callPackage ./petro_bot/package.nix { };
  wlroots_0_20 = prev.wlroots_0_20.overrideAttrs {
    patches = [
      (final.fetchpatch2 {
        url = "https://gitlab.freedesktop.org/wlroots/wlroots/-/commit/3a4773d89a465841e5fdecbe420f1ab6c0041277.diff";
        hash = "sha256-SsfsMDPXl/yy4WQ/1tszs2EHvqGLuJ/d4HracBir3no=";
      })
    ];
  };
}

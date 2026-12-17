final: prev: {
  afp = final.callPackage ./afp/package.nix { };
  apmc = final.callPackage ./apmc/package.nix { };
  macvdmtool = final.callPackage ./macvdmtool/package.nix { };
  petro_bot = final.callPackage ./petro_bot/package.nix { };
  swayfx-unwrapped = prev.swayfx-unwrapped.overrideAttrs (old: {
    patches = old.patches ++ [
      # handle LIBINPUT_CONFIG_SCROLL_CIRCULAR introduced in libinput 1.32.0
      (final.fetchpatch2 {
        name = "handle-libinput-config-scroll-circular.patch";
        url = "https://github.com/swaywm/sway/commit/1652c54b73f67df17b7b4ab0b0f7048204aa8104.patch?full_index=1";
        hash = "sha256-BZGG0e9vTwCNe1j5J0QUA7wKfqxSEz3w5OH8PgvIL+k=";
      })
    ];
  });
}

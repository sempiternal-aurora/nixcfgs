{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage {
  pname = "tuxvdmtool";
  version = "0.2-unstable-2026-06-05";

  src = fetchFromGitHub {
    owner = "AsahiLinux";
    repo = "tuxvdmtool";
    rev = "4f3fed6a8c7b6fc6f656efd8df7620b1dbcb30ee";
    hash = "sha256-dpdHSMNHxaTlr8JycvIw347HtMyWbjR0tTbEogg35bE=";
  };

  cargoHash = "sha256-bnBtchG87ya7nlf20Zv3htnZDN5jv29DKY+8nx5CK5o=";

  meta = {
    mainProgram = "tuxvdmtool";
    maintainers = [ lib.maintainers.sempiternal-aurora ];
  };
}

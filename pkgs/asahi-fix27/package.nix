{
  lib,
  rustPlatform,
  fetchFromGitHub,
  installShellFiles,
}:

rustPlatform.buildRustPackage {
  pname = "asahi-fix27";
  version = "0.1.0-unstable-2026-09-02";

  outputs = [
    "out"
    "man"
  ];

  src = fetchFromGitHub {
    owner = "AsahiLinux";
    repo = "asahi-fix27";
    rev = "7718b90e0dbc103a6845fca980252229e83cb453";
    hash = "sha256-bTuJ+0+RytHfzyc//IXzU1xl1wegORdK2TM/ntq7GnI=";
  };

  cargoHash = "sha256-on4AFy6uzP8QUQeiMYzHBFCjHa+V5Qtav4cyqc0F9nU=";

  nativeBuildInputs = [ installShellFiles ];

  postInstall = ''
    installManPage asahi-fix27.1
  '';

  meta = {
    mainProgram = "asahi-fix27";
    maintainers = [ lib.maintainers.sempiternal-aurora ];
  };
}

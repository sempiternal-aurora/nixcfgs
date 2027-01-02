{
  lib,
  rustPlatform,
  fetchFromGitHub,
  udevCheckHook,
}:

rustPlatform.buildRustPackage {
  pname = "kisd";
  version = "1.1.0-unstable-2026-09-27";

  outputs = [
    "out"
    "udev"
  ];

  src = fetchFromGitHub {
    owner = "AsahiLinux";
    repo = "kisd";
    rev = "28608c038bc994a672fb45d3aac38a4008bafbd9";
    hash = "sha256-oKrKYYFYHJBw62liDSaN+7cJmjEVDjxJhZwTJufC3Ik=";
  };

  cargoHash = "sha256-InJ0zfR00z8NyRc04ku1FO+jJSJB2eluelAZtlYpJc0=";

  postInstall = ''
    mkdir -p $udev
    mv etc $udev 
  '';

  doInstallCheck = true;
  nativeInstallCheckInputs = [ udevCheckHook ];

  meta = {
    mainProgram = "kisd";
    maintainers = [ lib.maintainers.sempiternal-aurora ];
  };
}

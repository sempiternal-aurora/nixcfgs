{
  stdenv,
  lib,
  fetchFromGitHub,
}:
stdenv.mkDerivation {
  pname = "macvdmtool";
  version = "0-unstable-2026-03-14";

  src = fetchFromGitHub {
    owner = "AsahiLinux";
    repo = "macvdmtool";
    rev = "b22ae51eb43a0e1daa21d41616ac899f28e7bf8a";
    hash = "sha256-df+aK3id7bhgArwWMw26JWLwDRyIIFzKaRUqOfg6o2c=";
  };

  installPhase = ''
    runHook preInstall
    install -Dm755 macvdmtool $out/bin/macvdmtool
    runHook postInstall
  '';

  meta = {
    description = "Apple Silicon to Apple Silicon VDM utility";
    homepage = "https://github.com/AsahiLinux/macvdmtool";
    license = lib.licenses.asl20;
    platforms = lib.platforms.darwin;
    maintainers = [ lib.maintainers.sempiternal-aurora ];
  };
}

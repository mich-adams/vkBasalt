{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:
stdenvNoCC.mkDerivation {
  name = "reshade";
  src = fetchFromGitHub {
    owner = "crosire";
    repo = "reshade";
    rev = "v6.8.0";
    hash = "sha256-K6QC7CLqy8M318n9WbuqGvcRF9g9abvDD/xbr7T+nXo=";
  };

  installPhase = ''
    mkdir -p $out
    cp $src/source/effect_* $out/
  '';

}

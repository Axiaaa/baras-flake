{
  appimageTools,
  lib,
  fetchurl,
  makeDesktopItem
}:

let
  version = "2026.11.29";
  pname = "baras";

  src = fetchurl {
    url = "https://github.com/baras-app/${pname}/releases/download/v${version}/BARAS_${version}_amd64.AppImage";
    hash = "sha256:43e27b532402f98072fe1a7bf2f94b652f51d6e4204ff2a7c601aab4f75a6bf1";
  };

in
appimageTools.wrapType2 {
  inherit pname version src;
  extraPkgs = pkgs: [ pkgs.libgpg-error ];


  desktop = makeDesktopItem {
    name = "Baras";
    desktopName = "Baras parser";
    comment = "SWTOR Parser";
    exec = "${pname}";
  };

  meta = {
      description = "Baras is a SWTOR Baras written in Rust";
      longDescription = ''The Battle Analysis and Raid Assessment System (BARAS) is the ultimate companion for SWTOR endgame content
      '';
      homepage = "https://baras-app.github.io/";
      license = lib.licenses.mit;
      maintainers = with lib.maintainers; [ pdubs ];
      platforms = lib.platforms.linux;
    };
}

{
  appimageTools,
  lib,
  fetchurl,
  makeDesktopItem
}:

let
  version = "2026.12.14";
  pname = "baras";

  src = fetchurl {
    url = "https://github.com/baras-app/${pname}/releases/download/v${version}/BARAS_${version}_amd64.AppImage";
    hash = "sha256:b939ecf608f4b0631ac5d2a8a8ca2fedc8002604a1c48d481c926f2f8f0a28cd";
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

{
  appimageTools,
  lib,
  fetchurl,
  makeDesktopItem
}:

let
  version = "2026.12.8";
  pname = "baras";

  src = fetchurl {
    url = "https://github.com/baras-app/${pname}/releases/download/v${version}/BARAS_${version}_amd64.AppImage";
    hash = "sha256:ee5624865e98771169fc941ece8c2561fd6cb19546a6e77eb3e7e52e3ad8d06b";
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

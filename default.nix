{
  appimageTools,
  lib,
  fetchurl,
  makeDesktopItem
}:

let
  version = "2026.12.1";
  pname = "baras";

  src = fetchurl {
    url = "https://github.com/baras-app/${pname}/releases/download/v${version}/BARAS_${version}_amd64.AppImage";
    hash = "sha256:dcdd30793542271fdb581508b3e16ed40bad529833ee6e36039d2c8b36f71a74";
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

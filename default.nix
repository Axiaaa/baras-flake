{
  stdenv,
  lib,
  fetchurl,
  pkgs,
  autoPatchelfHook,
  libayatana-appindicator
}:

stdenv.mkDerivation rec {

  version = "2026.12.30";
  pname = "baras";

  src = fetchurl {
    url = "https://github.com/baras-app/${pname}/releases/download/v${version}/BARAS_${version}_amd64.deb";
    hash = "sha256:5ef458eaa78958e7e184558268887121116f6b89654dc78f9676d9659f0ac4b3";
  };

  buildInputs = with pkgs; [
		gtk3
		libsoup_3
		alsa-lib
		pipewire
		webkitgtk_4_1
		gnomeExtensions.appindicator
   	dpkg #Having unpackCmd is APPARENTLY not necessary here as long as you import dpkg so Nix knows it's a .deb and how to unpack it, fuck off
  ];


  nativeBuildInputs = [
    autoPatchelfHook
  ];

  runtimeDependencies = [
  	libayatana-appindicator
  ];

  installPhase = ''
 		runHook preInstall

   	mkdir -p $out
    cp -R usr/share usr/lib usr/bin $out/

    runHook postInstall
  '';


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

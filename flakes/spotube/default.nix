{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  dpkg,
  makeWrapper,
  wrapGAppsHook3,
  glib-networking,
  gtk3,
  libappindicator,
  libnotify,
  libsoup_3,
  mpv-unwrapped,
  vlc,
  xdg-user-dirs,
  webkitgtk_4_1,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "spotube";
  version = "6.2.0";

  src = finalAttrs.passthru.sources.${stdenv.hostPlatform.system};

  nativeBuildInputs = [
    autoPatchelfHook
    dpkg
    makeWrapper
    wrapGAppsHook3
  ];

  buildInputs = [
    glib-networking
    gtk3
    libappindicator
    libnotify
    libsoup_3
    webkitgtk_4_1
  ];

  dontWrapGApps = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    if [ -d usr ]; then
      cp -r usr/* $out/
    fi
    if [ -d opt ]; then
      mkdir -p $out/opt
      cp -r opt/* $out/opt/
    fi
    runHook postInstall
  '';

  postFixup = ''
    binPath=$(find "$out" -maxdepth 5 -type f -executable -iname "spotube" | head -n 1)
    if [ -n "$binPath" ] && [ "$binPath" != "$out/bin/spotube" ]; then
      mkdir -p "$out/bin"
      makeWrapper "$binPath" "$out/bin/spotube" \
        "''${gappsWrapperArgs[@]}" \
        --prefix LD_LIBRARY_PATH : "$(dirname "$binPath")/lib:${lib.makeLibraryPath [ mpv-unwrapped vlc ]}" \
        --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
    elif [ -f "$out/bin/spotube" ]; then
      wrapProgram "$out/bin/spotube" \
        "''${gappsWrapperArgs[@]}" \
        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ mpv-unwrapped vlc ]}" \
        --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
    fi
  '';

  passthru.sources =
    let
      fetchArtifact =
        { suffix, hash }:
        fetchurl {
          name = "Spotube-${finalAttrs.version}-${suffix}";
          url = "https://github.com{finalAttrs.version}/Spotube-${suffix}";
          inherit hash;
        };
    in
    {
      "aarch64-linux" = fetchArtifact {
        suffix = "linux-aarch64.deb";
        hash = "sha256-MJinc7nHRYmsPx6H6gLYrRuqFjC6EA94hNpkINc6c/s=";
      };
      "x86_64-linux" = fetchArtifact {
        suffix = "linux-x86_64.deb";
        hash = "sha256-jdu/UKtXmovhm+Lk9MeN+3h2T+yFDEq/6jmDGfkC6Vk=";
      };
    };

  meta = {
    description = "Open source, cross-platform music streaming client";
    downloadPage = "https://github.com";
    homepage = "https://spotube.org";
    license = lib.licenses.agpl3Plus;
    mainProgram = "spotube";
    platforms = lib.attrNames finalAttrs.passthru.sources;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
})

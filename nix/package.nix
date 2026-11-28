{
  lib,
  rustPlatform,
  installShellFiles,
  cairo,
  gdk-pixbuf,
  glib,
  libxkbcommon,
  pam,
  pango,
  pkg-config,
  scdoc,
  version ? "git",
  shortRev ? "unknown",
  gdkPixbufSupport ? true,
  pangoSupport ? true,
}:

rustPlatform.buildRustPackage {
  pname = "nlock";
  inherit version;

  src = ../.;

  cargoLock = {
    lockFile = ../Cargo.lock;
  };

  buildNoDefaultFeatures = true;
  buildFeatures =
    [ ] ++ (lib.optional gdkPixbufSupport "gdk-pixbuf") ++ (lib.optional pangoSupport "pango");

  nativeBuildInputs = [
    installShellFiles
    pkg-config
    scdoc
  ];

  buildInputs = [
    cairo
    glib
    libxkbcommon
    pam
  ]
  ++ (lib.optional gdkPixbufSupport gdk-pixbuf)
  ++ (lib.optional pangoSupport pango);

  postBuild = ''
    sh build-doc.sh
  '';

  postInstall = ''
    mkdir -p $out/share/man/man1
    mkdir -p $out/share/man/man5
    install -Dm644 man/nlock.1 $out/share/man/man1/nlock.1
    install -Dm644 man/nlock.5 $out/share/man/man5/nlock.5

    installShellCompletion --cmd nlock \
      --bash <($out/bin/nlock completions bash) \
      --zsh <($out/bin/nlock completions zsh) \
      --fish <($out/bin/nlock completions fish)
  '';

  NLOCK_COMMIT = "${shortRev}"; # used to generate version string

  meta = with lib; {
    description = "Customisable, minimalist screen locker for Wayland";
    homepage = "https://github.com/OldUser101/nlock";
    license = licenses.gpl3Plus;
    platforms = platforms.linux;
    mainProgram = "nlock";
  };
}

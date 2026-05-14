{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    pkgs.vscode-fhs
    pkgs.dotnetCorePackages.sdk_10_0
    pkgs.gtk4
    pkgs.libadwaita
    pkgs.gdk-pixbuf
    pkgs.adwaita-icon-theme
    pkgs.gettext
    pkgs.intltool
    pkgs.autoconf-archive
  ];

  # Optional: set XDG and GTK environment variables
  shellHook = ''
    export XDG_DATA_DIRS="${pkgs.adwaita-icon-theme}/share:${pkgs.libadwaita}/share:$XDG_DATA_DIRS"
    export LD_LIBRARY_PATH="${pkgs.gtk4}/lib:${pkgs.libadwaita}/lib:$LD_LIBRARY_PATH"
    export DOTNET_ROOT="${pkgs.dotnetCorePackages.sdk_10_0}/share/dotnet"
  '';
}

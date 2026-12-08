{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  packages = with pkgs; [
    rustup
    pkg-config
    openssl
    cmake
    protobuf
    gnumake
    git
    curl
    jq
  ];

  shellHook = ''
    source ./scripts/env.sh
  '';
}

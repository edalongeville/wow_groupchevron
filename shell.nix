# Development shell with the tools tools/check.sh needs (Lua 5.1, luacheck, busted), without
# installing anything on the machine: `nix-shell --run 'tools/check.sh --no-install'`.
{ pkgs ? import <nixpkgs> { } }:
pkgs.mkShell {
  packages = [
    pkgs.lua5_1
    pkgs.lua51Packages.busted
    pkgs.lua51Packages.luacheck
  ];
}

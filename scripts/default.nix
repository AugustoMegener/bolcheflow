{ pkgs, ... }:
let
  rebuild-system = pkgs.writeShellScriptBin "rebuild-system" (builtins.readFile ./rebuild-system.sh);
  hyprdispatch = pkgs.writeShellScriptBin "hyprdispatch" (builtins.readFile ./hyprdispatch.sh);
  hyprfloat-kitty = pkgs.writeShellScriptBin "hyprfloat-kitty" (builtins.readFile ./hyprfloat-kitty.sh);
in
{
  home.packages = [
    rebuild-system
    hyprdispatch
    hyprfloat-kitty
  ];
}

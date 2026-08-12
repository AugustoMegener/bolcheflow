{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/master";

    bolchevim.url = "github:AugustoMegener/bolchevim"; 
  };
  outputs =
    inputs@{ home-manager, nixpkgs, bolchevim, ... }:
    let
      systems = [
        "x86_64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {

      homeModules.default = { pkgs, ... }: {
        imports = [ ./scripts ./programs ];
      };

      homeConfigurations = forAllSystems (
          system:
          home-manager.lib.homeManagerConfiguration {
            extraSpecialArgs = { inherit inputs; };
            modules = [
              ./scripts
              ./programs
            ];
          }
      );
    };
}

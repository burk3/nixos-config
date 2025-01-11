{
  description = "flake for ";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v0.4.1";
      # Optional but recommended to limit the size of your system closure.
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    programsdb = {
      url = "github:wamserma/flake-programs-sqlite";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixos-hardware,
      lanzaboote,
      programsdb,
      ...
    }:
    {
      nixosConfigurations = {
        freddie-kane = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            programsdb = programsdb;
          };
          modules = [
            nixos-hardware.nixosModules.framework-13-7040-amd
            lanzaboote.nixosModules.lanzaboote
            ./configuration.nix
          ];
        };
      };
    };
}

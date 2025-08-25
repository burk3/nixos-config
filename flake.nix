{
  description = "flake for ";

  inputs = {
    determinate.url = "https://flakehub.com/f/DeterminateSystems/determinate/*";
    # nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05"; # og
    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0"; # switch to flakehub stable nixpkgs
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v0.4.2";
      # Optional but recommended to limit the size of your system closure.
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    programsdb = {
      url = "github:wamserma/flake-programs-sqlite";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    catppuccin.url = "github:catppuccin/nix";
    niri.url = "github:sodiboo/niri-flake";
  };

  outputs =
    {
      self,
      determinate,
      nixpkgs,
      nixos-hardware,
      lanzaboote,
      programsdb,
      catppuccin,
      niri,
      ...
    }:
    {
      nixosConfigurations = {
        freddie-kane = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          #specialArgs = {
          #  programsdb = programsdb;
          #};
          modules = [
            determinate.nixosModules.default
            nixos-hardware.nixosModules.framework-13-7040-amd
            lanzaboote.nixosModules.lanzaboote
            catppuccin.nixosModules.catppuccin
            niri.nixosModules.niri
            programsdb.nixosModules.programs-sqlite
            ./modules/ensure-pcr.nix
            ./configuration.nix
            ./hosts/freddie-kane/configuration.nix
          ];
        };
        juicy-j = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            determinate.nixosModules.default
            nixos-hardware.nixosModules.framework-desktop-amd-ai-max-300-series
            lanzaboote.nixosModules.lanzaboote
            catppuccin.nixosModules.catppuccin
            niri.nixosModules.niri
            programsdb.nixosModules.programs-sqlite
            #./modules/ensure-pcr.nix
            ./configuration.nix
            ./hosts/juicy-j/configuration.nix
          ];
        };
      };
    };
}

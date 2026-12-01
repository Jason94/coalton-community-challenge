{
  description = "Fantasy RPG";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    git-hooks.url = "github:cachix/git-hooks.nix";
    git-hooks.inputs.nixpkgs.follows = "nixpkgs";
    cl-nix-lite = {
      url = "github:judah-sotomayor/cl-nix-lite/fix-coalton-build";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        treefmt-nix.follows = "treefmt-nix";
        flake-parts.follows = "flake-parts";
      };
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:

    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      imports = with inputs; [
        treefmt-nix.flakeModule
        git-hooks.flakeModule
        cl-nix-lite.flakeModule
      ];
      perSystem =
        {
          config,
          self',
          inputs',
          pkgs,
          system,
          ...
        }:
        {
          treefmt = {
            programs = {
              nixfmt = {
                enable = true;
                strict = true;
              };

            };
          };
          cl-nix-lite = {
            enable = true;
            setPkgs = true;
          };
          pre-commit.settings = {
            package = pkgs.prek;
            hooks = {
              treefmt.enable = true;
              treefmt.package = config.treefmt.build.wrapper;
            };
          };

          packages.unique_fantasy_rpg =
            with pkgs.lispPackagesLite;
            lispDerivation (self: {
              src = pkgs.lib.cleanSource ./1_unique_fantasy_rpg;
              lispSystem = "unique-fantasy-rpg";
              lispDependencies = [ coalton ];
            });

          devShells.default = pkgs.mkShell {
            inherit (config.pre-commit) shellHook;

            packages = with pkgs; config.pre-commit.settings.enabledPackages ++ [ ];
          };
        };
    };
}

{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/89c2b2330e733d6cdb5eae7b899326930c2c0648";
    flake-parts.url = "github:hercules-ci/flake-parts";
    haskell-flake.url = "github:srid/haskell-flake";
    instance-control.url = "git+https://github.com/infinitumkiran/instance-control.git?rev=7a0ab66ffa44f8634857440701b8451a20436756";
  };
  outputs = inputs@{ self, nixpkgs, flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = nixpkgs.lib.systems.flakeExposed;
      imports = [ inputs.haskell-flake.flakeModule ];

      perSystem = { self', pkgs, ... }: {
        haskellProjects.default = {
          projectFlakeName = "classyplate";
          basePackages = pkgs.haskell.packages.ghc98;
          packages = {
            instance-control.source = inputs.instance-control;
          };
          settings = {
            instance-control.jailbreak=true;
            instance-control.broken = false;
          };
          devShell = {
            tools = hp: {
              haskell-language-server = null;
            };
          };
        };
        packages.default = self'.packages.references;
      };
    };
}

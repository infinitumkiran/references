{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/89c2b2330e733d6cdb5eae7b899326930c2c0648";
    flake-parts.url = "github:hercules-ci/flake-parts";
    haskell-flake.url = "github:srid/haskell-flake";
    instance-control.url = "path:/home/kiran/repos/instance-control";
  };
  outputs = inputs@{ self, nixpkgs, flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = nixpkgs.lib.systems.flakeExposed;
      imports = [ inputs.haskell-flake.flakeModule ];

      perSystem = { self', pkgs, ... }: {
        haskellProjects.default = {
          projectFlakeName = "classyplate";
          basePackages = pkgs.haskell.packages.ghc96;
          packages = {
            instance-control.source = inputs.instance-control;
            record-dot-preprocessor.source="0.2.17";
            servant.source="0.20.2";
          };
          settings = {
            instance-control.jailbreak=true;
            instance-control.broken = false;
          };
                  };
        packages.default = self'.packages.references;
      };
    };
}

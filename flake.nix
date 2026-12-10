{
  description = "move-ment devshell flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
    # Used sparingly for when we need a more up to date version of something.
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    flakeUtils.url = "github:numtide/flake-utils";
  };

  outputs = {
    nixpkgs,
    flakeUtils,
    nixpkgs-unstable,
    ...
  }:
    flakeUtils.lib.eachDefaultSystem (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      formatter = pkgs.alejandra;
      devShells.default = pkgs.mkShell {
        name = "move-ment";

        buildInputs = with pkgs; [
          nodejs_22
          # Taking pnpm from the current node package so we don't have 2 versions of node floating around
          # nodejs_22.pkgs.pnpm
        ];

        shellHook = ''
          echo Printing versions:
          echo "node: $(node -v)"
          echo "pnpm: $(pnpm --version)"
          echo "python: $(python --version)"
          echo 'Happy hacking!'
          echo;
        '';
      };
    });
}

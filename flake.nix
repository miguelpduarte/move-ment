{
  description = "devshell flake";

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
      # We have to use import instead of nixpkgs.legacyPackages to apply `config`
      pkgs = import nixpkgs {
        inherit system;
        # Because of the currently used old node version :/ get rid of it ASAP
        # config.permittedInsecurePackages = [
        # "nodejs-10.24.1"
        # "python-2.7.18.8"
        # ];
      };
      # Yes I hate it to, but one upgrade at a time
      # buildNodeJs = pkgs.callPackage <nixpkgs/pkgs/development/web/nodejs/nodejs.nix> {};
      # node-10 = buildNodeJs {
      # enableNpm = true;
      # version = "10.24.1";
      # sha256 = "sha256-1y/CwkRgO0Zo2pQIHcTWBn1Gf9+gJuBqJ0AS8WYASAw=";
      # };
    in {
      formatter = pkgs.alejandra;
      devShells.default = pkgs.mkShell {
        name = "move-ment";

        buildInputs = with pkgs; [
          # pnpm # eventually migrate to this
          # node-10
          nodejs_18
          pnpm_10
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

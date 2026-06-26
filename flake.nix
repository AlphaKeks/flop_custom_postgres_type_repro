{
  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-26.05";
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
      ];

      perSystem =
        {
          inputs,
          system,
          pkgs,
          ...
        }:
        let
          beamPackages = pkgs.beam28Packages;
        in
        {
          devShells.default = import ./shell.nix {
            inherit pkgs beamPackages;
          };
        };
    };
}

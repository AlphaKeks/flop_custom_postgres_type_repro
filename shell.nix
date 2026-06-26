{
  pkgs,
  beamPackages ? pkgs.beamPackages,
}:
pkgs.mkShell {
  packages = pkgs.lib.flatten [
    (with pkgs; [
      postgresql_18
    ])

    (with beamPackages; [
      elixir_1_20
      expert
    ])
  ];
}

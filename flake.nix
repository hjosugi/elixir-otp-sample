{
  description = "OTP の監督とカウンター";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable-small";

  outputs = { nixpkgs, ... }: {
    devShells = nixpkgs.lib.genAttrs
      [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-darwin" ]
      (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          beam = pkgs.beam.packages.erlang_29;
        in {
          default = pkgs.mkShell {
            packages = [ pkgs.go-task pkgs.beam.interpreters.erlang_29 beam.elixir_1_20 ];
          };
        });
  };
}

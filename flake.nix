{
  description = "SICP study environment with Racket";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          name = "sicp";

          buildInputs = with pkgs; [
            racket
          ];

          shellHook = ''
            echo "SICP Environment"
            echo "  Racket: $(racket --version)"
            echo ""

            if ! raco pkg show sicp 2>/dev/null | grep -q "^sicp"; then
              echo "Installing SICP Racket package..."
              raco pkg install sicp
              echo "sicp package installed."
              echo ""
            fi
          '';
        };
      }
    );
}

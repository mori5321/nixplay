{
  description = "Rust dev environment using Nix flakes";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";  
  };

  outputs = { self, nixpkgs }:
    let
      system = "aarch64-darwin";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShell.${system} = pkgs.mkShell {
        buildInputs = with pkgs; [
          go-task
          rustc
          cargo
          rust-analyzer
          process-compose
          postgresql_16
        ];

        shellHook = ''
        '';
      };
    };
}



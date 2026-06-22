{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }: 
  let
    systems = [ "x86_64-linux" ];
  in flake-utils.lib.eachSystem systems (system: 
    let 
      pkgs = import nixpkgs { inherit system; };

      pname = "rstrict";
      version = "0.1.14";

      src = ./.;
    in {
      packages.default = pkgs.rustPlatform.buildRustPackage {
        inherit pname;
        inherit src;
        inherit version;

        cargoLock = {
          lockFile = ./Cargo.lock;
        };
      };
    }
  );
}

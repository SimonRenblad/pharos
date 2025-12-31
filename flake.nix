{
  description = "Pharos Static Binary Analysis Framework";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      pkgs = import nixpkgs { system = "x86_64-linux"; };
      rose = pkgs.stdenv.mkDerivation {
        pname = "rose";
        version = "v0.11.145.18";
        src = pkgs.fetchFromGitHub {
          owner = "rose-compiler";
          repo = "rose";
          rev = "develop";
          sha256 = "sha256-pOgIVj68rSMbJ5dv65KDLCGd6Ta4TjTkKS+Oh+hL0JQ=";
        };
        buildInputs = with pkgs; [
          boost cmake
        ];
        dontConfigure = true;
        buildPhase = ''
          mkdir release
          cd release
          cmake -DCMAKE_INSTALL_PREFIX=$out \
            -DENABLE_BINARY_ANALYSIS=on  \
            -DENABLE_C=off \
            -DENABLE_JAVA=off \
            -DENABLE_FORTRAN=off \
            -DDISABLE_TUTORIAL_DIRECTORY=on \
            -DDISABLE_TESTS_DIRECTORY=on ..
          make
        '';
      };
      # pharos = pkgs.stdenv.mkDerivation {
      #   pname = "pharos";
      #   version = "";
      #   src = ./.;
      #   buildInputs = with pkgs; [
      #     flex
      #     ghostscript
      #     bzip2
      #     git
      #     subversion
      #     automake
      #     libtool
      #     bison
      #     python3
      #     ncurses
      #     vim
      #     sqlite
      #     zlib
      #     cmake
      #     libyaml
      #     boost
      #     libxml2
      #     ninja
      #     z3
      #     swi-prolog
      #   ];
      #   buildPhase = "";
      #   installPhase = "";
      # };
    in
    {
      packages.x86_64-linux.default = rose;
    };
}

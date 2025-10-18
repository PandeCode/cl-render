{pkgs ? import <nixpkgs> {}}:
pkgs.mkShell {
  packages = with pkgs; [
    sbcl
    fnlfmt

    # (
    #   let
    #     fhsEnv = pkgs.buildFHSEnvBubblewrap {
    #       name = "fhs-env";
    #       targetPkgs = pkgs: with pkgs; [roswell];
    #       runScript = "bash";
    #     };
    #   in
    #     pkgs.stdenvNoCC.mkDerivation rec {
    #       pname = "cl-lsp";
    #       version = "3694408704";
    #
    #       src = pkgs.fetchFromGitHub {
    #         owner = "cxxxr";
    #         repo = pname;
    #         rev = "v${version}";
    #         hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
    #       };
    #
    #       buildPhase = ''
    #         ${fhsEnv}/bin/fhs-env bash -c "ros install lem-project/lem cxxxr/cl-lsp > /dev/null 2> /dev/null && realpath ~/.roswell/bin/cl-lsp" > path
    #       '';
    #
    #       installPhase = ''
    #         mkdir -p $out/bin
    #         cp $(cat path) $out/bin/${pname}
    #       '';
    #     }
    # )
  ];

  shellHook = ''
    # export PATH=$PATH:
  '';
}

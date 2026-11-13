{
  lib,
  pkgs,
  ...
}:

let
  cmdgraph = pkgs.buildNpmPackage {
    pname = "cmdgraph";
    version = "0.5.2";

    src = pkgs.fetchFromGitHub {
      owner = "haoliangyu";
      repo = "cmdgraph";
      rev = "v0.5.2";
      hash = "sha256-Fuwkyq6o+73rews843zdQ9dOCK9ImSv+xY0MTpCAHkA=";
    };

    npmDepsHash =  "sha256-6SAm57doVrtpx4njAbnwl52fWdG9QAC5EQYSoWOakyY=";

    nativeBuildInputs = [ pkgs.nodejs ];

    npmBuild = "npm run build";

    meta = with lib; {
      description = "Document any CLI for humans and agents";
      homepage = "https://github.com/haoliangyu/cmdgraph";
      license = licenses.mit;
      mainProgram = "cmdgraph";
      platforms = platforms.unix;
    };
  };
in
{
  home.packages = [
    cmdgraph
  ];
}

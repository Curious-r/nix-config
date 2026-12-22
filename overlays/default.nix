let
  sources = import ../npins;
in
{
  curious = import "${sources.curious}/overlay.nix";

  ccicnce113424 =
    final: _prev:
    let
      packages = import "${sources.ccicnce113424}/pkgs" {
        pkgs = final;
      };
    in
    {
      ccicnce113424 = {
        inherit (packages)
          honk-core
          doona-web
          doona-lite
          ;
      };
    };

  crychic =
    final: _prev:
    let
      pin = sources.crychic;
      repository = pin.repository;

      gitUrl =
        if repository.type == "Git" then
          repository.url
        else if repository.type == "GitHub" then
          "https://github.com/${repository.owner}/${repository.repo}.git"
        else
          throw "Unsupported Crychic repository type: ${repository.type}";

      base = import "${pin}";

      sourceInfo = builtins.fetchGit {
        url = gitUrl;
        ref = pin.branch;
        rev = pin.revision;
        submodules = pin.submodules;
      };

      packages = base.packages.${final.stdenv.hostPlatform.system};

      crychic-unwrapped = packages.crychic-unwrapped.override {
        inherit sourceInfo;
      };
    in
    {
      crychic = packages.crychic.override {
        inherit crychic-unwrapped;
      };
    };

  # This one exposes packages from llm-agents.nix.
  # The upstream overlay requires its flake evaluation context,
  # so we use our local package evaluator with the npins source.
  llm-agents = final: _prev: {
    "llm-agents" = import ../lib/llm-agents.nix {
      pkgs = final;
      inherit sources;
    };
  };
  # This one brings our custom packages from the 'pkgs' directory.
  # Use `final` directly, not `final.pkgs`.
  additions = final: _prev: import ../pkgs final;

  # This one contains whatever you want to overlay.
  # You can change versions, add patches, set compilation flags, anything really.
  modifications = _final: _prev: { };
}

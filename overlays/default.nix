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

  crychic = (import "${sources.crychic}" { }).overlays.default;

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

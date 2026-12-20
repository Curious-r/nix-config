{ ... }:
{
  nix.settings = {
    substituters = [
      "https://crychic.cachix.org"
    ];
    trusted-public-keys = [
      "crychic.cachix.org-1:4m+TnbPI+CZ0NxH4elwl8YWX/9HdtwnvxgDVUdrw0cI="
    ];
  };
}

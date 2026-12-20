{ ... }:
{
  nix.settings = {
    extra-substituters = [
      "https://crychic.cachix.org"
    ];

    extra-trusted-public-keys = [
      "crychic.cachix.org-1:4m+TnbPI+CZ0NxH4elwl8YWX/9HdtwnvxgDVUdrw0cI="
    ];
  };
}

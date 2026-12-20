{
  lib,
  pkgs,
  ...
}:
{
  nix = {
    package = lib.mkDefault pkgs.lixPackageSets.latest.lix;
    settings = {

      extra-substituters = [
        # Nix community's cache server
        "https://nix-community.cachix.org"
        # 自己的 Cachix 缓存：CI 构建产物
        "https://curious.cachix.org"
      ];

      extra-trusted-public-keys = [
        # Nix community's cache server
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        # 自己的 Cachix 缓存
        "curious.cachix.org-1:5dkD/spZ5UAuL9K84Fy2xCdtfey1TAWj2RKUu2sjy3E="
      ];
    };
  };
}

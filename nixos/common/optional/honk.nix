{
  pkgs,
  nixosModules,
  ...
}:
{
  imports = [ nixosModules.honk-core ];

  services.honk-core = {
    enable = true;
    package = pkgs.ccicnce113424.honk-core;

    tproxyPort = 12345;
    openFirewall = true;

    doona = {
      enable = true;
      package = pkgs.ccicnce113424.doona-web;
    };
  };
}

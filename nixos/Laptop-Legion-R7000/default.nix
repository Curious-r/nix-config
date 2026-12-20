# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running `nixos-help`).
{
  pkgs,
  ...
}:
{
  imports = [
    ../common/optional/nix/substituters/mainland.nix
    # ../common/optional/nix/substituters/g480.nix
    /common/optional/nix/substituters/crychic.nix
    ../common/optional/preservation/curious/desktop.nix
    ../common/optional/boot/plymouth.nix
    ../common/optional/kmscon.nix
    ../common/optional/desktop/discrete/dux-greeter.nix
    ../common/optional/desktop/discrete/dux-shell.nix
    ../common/optional/desktop/discrete/dux-files.nix
    ../common/optional/desktop/discrete/gvfs.nix
    ../common/optional/desktop/discrete/dux-search.nix
    ../common/optional/desktop/discrete/dux-calendar.nix
    ../common/optional/desktop/discrete/upower.nix
    ../common/optional/desktop/discrete/power-profiles-daemon.nix
    ../common/optional/desktop/discrete/niri.nix
    ../common/optional/desktop/discrete/oo7/basic.nix
    ../common/optional/desktop/discrete/oo7/greetd.nix
    ../common/optional/desktop/discrete/cursors.nix
    ../common/optional/desktop/discrete/icon.nix
    ../common/optional/input-method.nix
    # ../common/optional/daed.nix
    # ../common/optional/preservation/daed.nix
    ../common/optional/honk.nix
    ../common/optional/preservation/honk.nix
    ../common/optional/steam.nix
    ../common/optional/vaultix/curious/ssh.nix
    ../common/optional/vaultix/curious/git.nix
    ../common/optional/vaultix/curious/rclone.nix
    ../common/optional/solaar.nix
    ../common/optional/openrazer.nix
    ../common/optional/users/users/curious/openrazer.nix
    ../common/optional/security/fido-remote-agent.nix

    ./boot.nix
    ./users.nix
    ./vaultix.nix
    ./networking.nix
    ./nix-ld.nix

    # 仅作样例，暂时不启用。
    # ./ollama.nix

    # Hardware configuration.
    ./hardware.nix
    ./nvidia.nix
  ];

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = [
    pkgs.wget
  ];

  # Some programs need SUID wrappers; they can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value, read the documentation for this option
  # (e.g. man configuration.nix or see https://nixos.org/nixos/options.html).
  system.stateVersion = "26.11"; # Did you read the comment?
}

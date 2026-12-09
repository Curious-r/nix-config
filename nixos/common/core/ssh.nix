{
  lib,
  ...
}:
{
  # Enable the OpenSSH daemon.
  services.openssh.enable = lib.mkDefault true;

  # Enable user service for ssh agent.
  programs.ssh.startAgent = true;
}

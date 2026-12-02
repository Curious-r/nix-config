{ ... }:
{
  preservation.preserveAt."/persistent" = {
    directories = [
      "/var/lib/honk"
    ];

    files = [
      "/etc/honk/config.dae"
    ];
  };
}

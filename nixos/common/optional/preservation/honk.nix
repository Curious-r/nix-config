{ ... }:
{
  preservation.preserveAt."/persistent" = {
    directories = [
      "/var/lib/honk"
    ];

    # 暂时不 persist 这个文件，不然和 doona 冲突，它采用原子更新形式写配置
    # files = [
    #   "/etc/honk/config.dae"
    # ];
  };
}

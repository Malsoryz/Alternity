{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.attic-client
  ];

  services.atticd = {
    enable = true;
    environmentFile = "/etc/atticd.env";

    settings = {
      listen = "127.0.0.1:8085";
      allowed-hosts = [
        "127.0.0.1"
        "127.0.0.1:8085"
        "localhost"
        "localhost:8085"
      ];
      api-endpoint = "http://127.0.0.1:8085/";

      database.url = "sqlite:///var/lib/atticd/server.db?mode=rwc";

      storage = {
        type = "local";
        path = "/var/lib/atticd/storage";
      };

      garbage-collection = {
        interval = "12 hours";
        default-retention-period = "30 days";
      };
    };
  };

  nix.settings = {
    trusted-substituters = [ "http://127.0.0.1:8085/local?priority=10" ];
    trusted-public-keys = [ "local:CU7MaLK8+5JfiWAv7d7Zn/m4PTUs5Xv1jlXsA6JwG1M=" ];
  };
}

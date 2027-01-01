{
  lib,
  config,
  vars,
  pkgs,
  ...
}:

{
  options = { };
  config = {
    services.hydra = {
      enable = true;
      hydraURL = "http://${config.networking.hostName}:3000";
      notificationSender = "hydra@myria.dev";
      useSubstitutes = true;
      queueRunner.grpc = {
        address = "0.0.0.0";
      };
      extraConfig = ''
        store_uri = file:///var/lib/nix-cache?compression=zstd&secret-key=/var/lib/hydra/cache-priv-key.pem
        upload_logs_to_binary_cache = false
      '';
    };

    networking.firewall.interfaces.wg0.allowedTCPPorts = [ 8080 ];

    services.nginx = {
      enable = true;
      virtualHosts."nix-origin" = {
        listen = [
          {
            addr = "10.100.0.2";
            port = 8080;
          }
        ];
        root = "/var/lib/nix-cache";
        extraConfig = ''
          if ($request_method !~ ^(GET|HEAD)$) { return 405; }
          autoindex off;
        '';
      };
    };

    systemd.tmpfiles.settings."nix-cache"."/var/lib/nix-cache"."d" = {
      mode = "0755";
      user = "hydra-queue-runner";
      group = "hydra";
    };

    systemd.services.nginx = {
      after = [ "wireguard-wg0.service" ];
      requires = [ "wireguard-wg0.service" ];
    };

    services.hydra-builder = {
      enable = true;
      queueRunnerAddr = "http://127.0.0.1:50051";
      settings = {
        maxJobs = 2;
        buildCores = 8;
      };
    };

    networking.wireguard.interfaces.wg0 = {
      inherit (vars.wireguard) ips peers;
      privateKeyFile = "/var/lib/wireguard/private.key";
    };
  };
}

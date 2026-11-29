{
  lib,
  config,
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
    };
  };
}

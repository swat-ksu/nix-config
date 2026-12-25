{
  inputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  services.tailscale = {
    enable = true;
    authKeyFile = config.sops.secrets.tailscaleAuthKey.path;
    extraUpFlags = [ "--ssh" ];
  };
}

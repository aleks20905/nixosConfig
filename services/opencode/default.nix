{
  config,
  pkgs,
  ...
}:
{

  # opencode serve exposes an unauthenticated HTTP API; only open this to trusted networks
  sops.secrets.opencode_password = { };

  systemd.services.opencode = {
    description = "opencode AI coding agent server";
    after = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      User = "aleks";
      WorkingDirectory = "/home/aleks";
      ExecStart = "${pkgs.opencode}/bin/opencode serve --hostname 0.0.0.0 --port 4040";
      EnvironmentFile = config.sops.secrets.opencode_password.path;
      Restart = "on-failure";
    };
  };

  networking.firewall.allowedTCPPorts = [ 4040 ];

}

{ pkgs, config, ... }:
{

  imports = [

    ../../services/ssh

    ../../services/factorio-headless

    ../../services/cloudeflared

    # ../../services/gotth

    ../../services/homepage
    # ../../services/curtisDashboard

    ../../services/playit-agent

    ../../services/opencode

    # ../../services/minecraft
    # ../../services/minecraft/testsb4.nix

  ];

}

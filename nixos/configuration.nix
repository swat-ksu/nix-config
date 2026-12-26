# This is your system's configuration file.
# Use this to configure your system environment (it replaces /etc/nixos/configuration.nix)
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  # You can import other NixOS modules here
  imports = [
    # If you want to use modules from other flakes (such as nixos-hardware):
    # inputs.hardware.nixosModules.common-cpu-amd
    # inputs.hardware.nixosModules.common-ssd

    # You can also split up your configuration and import pieces of it here:
    # ./users.nix

    # Import your generated (nixos-generate-config) hardware configuration
    ./hardware-configuration.nix

    # Import disk configuration
    ./disko.nix

    ../modules/common.nix
    ../modules/sops.nix
    ../modules/tailscale.nix
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # TODO: Set your hostname
  networking.hostName = "swat";

  # TODO: Configure your system-wide user settings (groups, etc), add more users as needed.
  users.users = {
    admin = {
      isNormalUser = true;
      # TODO: Be sure to add any other groups you need (such as networkmanager, audio, docker, etc)
      extraGroups = [
        "wheel"
        "docker"
      ];
      # TODO: You can set an initial password for your user.
      # If you do, you can skip setting a root password by passing '--no-root-passwd' to nixos-install.
      # Be sure to change it (using passwd) after rebooting!
      initialPassword = "4";
      openssh.authorizedKeys.keys = [
        # TODO: Add your SSH public key(s) here, if you plan on using SSH to connect
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO2qzssuNq1tajpsGGBev6COc3N6+WbM5Qk9d6TK+vea bradley@Bradleys-MacBook-Air.local"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPS6RMO9mF7JYwQ6cWmozVvs0GfnQmSrhsbwSMsJf8Rw avalsch@pm.me"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFkBa8xtxWSlPamdQTlpoF2P0DUx9xo1pwPuvlZC0dfA btm74@DESKTOP-02IL8UH"
      ];
    };
  };

  # Enable passwordless sudo
  security.sudo.wheelNeedsPassword = false;

  # Global packages
  environment.systemPackages = with pkgs; [
    git
    vim
  ];

  # Enable Docker
  virtualisation.docker.enable = true;

  # This setups a SSH server. Very important if you're setting up a headless system.
  # Feel free to remove if you don't need it.
  services.openssh = {
    enable = true;
    settings = {
      # Opinionated: forbid root login through SSH.
      PermitRootLogin = "no";
      # Opinionated: use keys only.
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  system.stateVersion = "27.05";
}

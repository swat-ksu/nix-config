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
  ];

  nixpkgs = {
    # You can add overlays here
    overlays = [
      # If you want to use overlays exported from other flakes:
      # neovim-nightly-overlay.overlays.default

      # Or define it inline, for example:
      # (final: prev: {
      #   hi = final.hello.overrideAttrs (oldAttrs: {
      #     patches = [ ./change-hello-to-hi.patch ];
      #   });
      # })
    ];
    # Configure your nixpkgs instance
    config = {
      # Disable if you don't want unfree packages
      allowUnfree = true;
    };
  };

  nix = {
    settings = {
      # Enable flakes and new 'nix' command
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      # Opinionated: disable global registry
      flake-registry = "";
    };
    # Opinionated: disable channels
    channel.enable = false;
  };

  # FIXME: Add the rest of your current configuration

  # TODO: Set your hostname
  networking.hostName = "abel";

  # TODO: Configure your system-wide user settings (groups, etc), add more users as needed.
  users.users = {
    admin = {
      isNormalUser = true;
      # TODO: Be sure to add any other groups you need (such as networkmanager, audio, docker, etc)
      extraGroups = [ "wheel" ];
      # TODO: You can set an initial password for your user.
      # If you do, you can skip setting a root password by passing '--no-root-passwd' to nixos-install.
      # Be sure to change it (using passwd) after rebooting!
      initialPassword = "4";
      openssh.authorizedKeys.keys = [
        # TODO: Add your SSH public key(s) here, if you plan on using SSH to connect
        "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDR1DxsxUW3sLaouLR4mnL8k3wxNzAnmOIx7okM5c48gyLO/o78mUJ/xgE6U5jNl+LKRluLBRN59SHI16ooiHSQOJhyJVjCUlAntYxxzDOBht1sJfz9fxsVeOfaNBENsY2hKlW5PX3IQy2PfJRf7VSZC+oYcfIjmVuCGRocGxSgJ8rFj85I1upeWp8Ak+C8V+3elBfHLAHtxIbi5ByV17DUWlM98klAKOVmqEvO+Aaec2O2eyh+jTwyjkwIiRbEBizFQFRM7rnHcHUmfOUMWG7Sp1ue77CNa+Xip/N0bo5TkOXmxbKsAf4Mw71PoEv8F5Gj+Zhsa8YKT6X4Vy98684ByiHFYVY/XYrVpYr3jWV8BGVStMg9PnpiJ0FQjYpRiDtClK08MbkTjDkJw4Fss7A4+dU4m7CRrWLCh5mPpfBDEX9txemD5We9D/ZTL9/Gvnd8Ce6RACVFg6MuaOwYlHbcHiol4qZa9IOugiwDMJikEPP8ABuiakV72ORxOXDSvRU= bradley@Bradleys-MacBook-Air.local"
      ];
    };
  };

  # This setups a SSH server. Very important if you're setting up a headless system.
  # Feel free to remove if you don't need it.
  services.openssh = {
    enable = true;
    settings = {
      # Opinionated: forbid root login through SSH.
      PermitRootLogin = "no";
      # Opinionated: use keys only.
      PasswordAuthentication = false;
    };
  };

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  system.stateVersion = "26.11";
}

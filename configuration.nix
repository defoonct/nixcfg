{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  system.stateVersion = "26.11";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot/efi";

  boot.initrd.luks.devices."luks" = {
    device = "/dev/disk/by-label/cryptroot";
    allowDiscards = true;
  };

  networking.hostName = "foobar";

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Stockholm";

  i18n.defaultLocale = "en_US.UTF-8";

  console = { keyMap = "la-latin1"; };

  nix = {
    package = pkgs.nixVersions.stable;
    settings.experimental-features = [ "nix-command" "flakes" ];
  };

  nixpkgs.config.allowUnfree = true;

  users.groups.main = { gid = 1000; };

  users.users.foobar = {
    isNormalUser = true;
    group = "main";
    home = "/home/foobar";
    extraGroups = [ "networkmanager" "wheel" ];
    uid = 1000;
  };

  environment.localBinInPath = true;

  services.udisks2.enable = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
    pinentryPackage = pkgs.pinentry-tty;
  };

  programs.nano.enable = false;

  environment.defaultPackages = with pkgs; [ git rsync vim ];
}

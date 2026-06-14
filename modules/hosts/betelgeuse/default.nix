{ inputs, ... }:
{
  flake.nixosConfigurations.betelgeuse = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";

    modules = [
      inputs.self.modules.nixos.home-manager
      inputs.self.modules.nixos.land

      (
        {
          config,
          lib,
          pkgs,
          modulesPath,
          ...
        }:
        {
          imports = [
            (modulesPath + "/hardware/network/broadcom-43xx.nix")
            (modulesPath + "/installer/scan/not-detected.nix")
          ];

          # Hardware
          boot.initrd.availableKernelModules = [
            "xhci_pci"
            "ahci"
            "usb_storage"
            "usbhid"
            "sd_mod"
          ];
          boot.initrd.kernelModules = [ ];
          boot.kernelModules = [
            "kvm-intel"
            "hci_vhci"
          ];
          boot.extraModulePackages = [ ];

          fileSystems."/" = {
            device = "/dev/disk/by-uuid/f115406d-2fb5-4b70-b752-16b1474c9730";
            fsType = "ext4";
          };

          fileSystems."/boot" = {
            device = "/dev/disk/by-uuid/718E-BB16";
            fsType = "vfat";
            options = [
              "fmask=0077"
              "dmask=0077"
            ];
          };

          swapDevices = [ ];

          nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
          hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

          # Boot
          boot.loader.systemd-boot.enable = true;
          boot.loader.efi.canTouchEfiVariables = true;

          # Networking
          networking.hostName = "betelgeuse";
          networking.networkmanager.enable = true;
          programs.nm-applet.enable = true;

          # Bluetooth
          hardware.bluetooth.enable = true;
          virtualisation.libvirtd.enable = true;

          # Locale
          time.timeZone = "America/Los_Angeles";
          i18n.defaultLocale = "en_US.UTF-8";
          i18n.extraLocaleSettings = {
            LC_ADDRESS = "en_US.UTF-8";
            LC_IDENTIFICATION = "en_US.UTF-8";
            LC_MEASUREMENT = "en_US.UTF-8";
            LC_MONETARY = "en_US.UTF-8";
            LC_NAME = "en_US.UTF-8";
            LC_NUMERIC = "en_US.UTF-8";
            LC_PAPER = "en_US.UTF-8";
            LC_TELEPHONE = "en_US.UTF-8";
            LC_TIME = "en_US.UTF-8";
          };

          # Desktop
          services.xserver.enable = true;
          services.xserver.displayManager.lightdm.enable = true;
          services.xserver.desktopManager.lxqt.enable = true;
          services.xserver.xkb = {
            layout = "us";
            variant = "";
          };

          # Audio
          services.printing.enable = true;
          services.pulseaudio.enable = false;
          security.rtkit.enable = true;
          services.pipewire = {
            enable = true;
            alsa.enable = true;
            alsa.support32Bit = true;
            pulse.enable = true;
          };

          # User
          users.users.land.extraGroups = [
            "networkmanager"
            "wheel"
          ];

          environment.systemPackages = [
            pkgs.ghostty
            pkgs.wl-clipboard
          ];

          programs.firefox.enable = true;
          programs.niri.enable = true;
          programs.dms-shell.enable = true;
          services.displayManager.dms-greeter = {
            enable = true;
            compositor.name = "niri"; # Or "hyprland" or "sway"
          };

          nixpkgs.config.allowUnfree = true;

          nix.settings.experimental-features = [
            "nix-command"
            "flakes"
          ];

          system.stateVersion = "26.05";
        }
      )
    ];
  };
}

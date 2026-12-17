{ pkgs-unstable, lib, ... }:

{
    imports = [
        ./hardware.nix
    ];

    swapDevices = [{
        device = "/swapfile";
        size = 16 * 1024;  # MB
        randomEncryption.enable = true;
    }];

    boot.blacklistedKernelModules = [ "nouveau" ];
    boot.supportedFilesystems = [ "zfs" ];
    boot.zfs.forceImportRoot = false;
    boot.zfs.extraPools = [ "data" ];

    nix.settings = {
        cores = 8;
        max-jobs = 12;
    };

    nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
        "nvidia-x11"
        "nvidia-kernel-modules"
    ];

    networking.hostName = "main";
    networking.hostId = "1a0f47f2";
    networking.useNetworkd = true;

    systemd.network.wait-online.enable = false;

    services.resolved.enable = true;
    services.avahi.enable = true;
    services.avahi.nssmdns4 = true;

    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
    };

    services.mpd = {
        enable = true;
        user = "aeraglyx";
        settings = {
            music_directory = "/home/aeraglyx/moosic";
            audio_output = [{
                type = "pipewire";
                name = "pipewire output";
            }];
        };
    };

    systemd.services.mpd.environment = {
        XDG_RUNTIME_DIR = "/run/user/1000";
    };

    services.xserver.videoDrivers = [ "nvidia" ];

    hardware = {
        graphics.enable = true;
        nvidia = {
            modesetting.enable = true;
            powerManagement.enable = true;
            powerManagement.finegrained = false;
            open = false;
            nvidiaSettings = false;
            branch = "legacy_580";
        };
    };

    environment.systemPackages = with pkgs-unstable; [

        # hardware
        liquidctl
        sshfs

        # utils
        showmethekey
        tesseract
        czkawka

        # capture
        flameshot
        gpu-screen-recorder

        # cli tools
        ffmpeg
        imagemagick
        yt-dlp

        # music
        rmpc
        puddletag

        # media creation
        blender
        blender_5_2
        blender_5_3

        # messaging
        signal-desktop

        # browsers
        google-chrome
        tor-browser
    ];

    system.stateVersion = "24.11";
}

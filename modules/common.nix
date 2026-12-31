{ pkgs, pkgs-unstable, lib, ... }:

{
    nix.settings = {
        experimental-features = [ "nix-command" "flakes" ];
        warn-dirty = false;
        download-buffer-size = 524288000;
        use-xdg-base-directories = true;
        allowed-users = [ "@wheel" ];
    };

    time.timeZone = "Europe/Prague";

    users.users.aeraglyx = {
        isNormalUser = true;
        description = "aeraglyx";
        extraGroups = [ "networkmanager" "wheel" ];
    };

    documentation = {
        doc.enable = false;
        info.enable = false;
    };

    system.activationScripts = {
        diff = {
            supportsDryActivation = true;
            text = ''
                if [ -e /run/current-system ]; then
                    echo " "
                    PATH=$PATH:${lib.makeBinPath [ pkgs-unstable.dix ]}
                    dix diff --color=always /run/current-system "$systemConfig" | tail -n +3
                    echo " "
                fi
            '';
        };
    };

    security.protectKernelImage = true;
    security.sudo.extraConfig = "Defaults pwfeedback";
    security.sudo.execWheelOnly = true;

    xdg.directories.enable = true;

    programs.ssh = {
        startAgent = true;
        enableAskPassword = true;
    };

    environment.sessionVariables = {
        SUDO_EDITOR = "nvim";
        EDITOR      = "nvim";
        VISUAL      = "nvim";
        MANPAGER    = "nvim +Man!";

        HISTFILE       = "$XDG_STATE_HOME/bash/history";
        PYTHON_HISTORY = "$XDG_STATE_HOME/python/history";

        CARGO_HOME       = "$XDG_DATA_HOME/cargo";
        JULIA_DEPOT_PATH = "$XDG_DATA_HOME/julia";
    };

    environment.defaultPackages = lib.mkForce [ ];

    environment.systemPackages = with pkgs-unstable; [

        # CLI tools
        git
        zoxide
        ripgrep
        rsync
        tree-sitter
        tree
        wget
        unzip
        killall
        tealdeer
        translate-shell
        libqalculate
        dos2unix
        qrencode
        bat
        direnv
        nix-direnv
        eza
        exiftool
        dix

        # TUI apps
        neovim
        lazygit
        yazi
        tmux
        fzf
        nix-tree
        starship
        fastfetch
        btop
        cmatrix

        # Languages
        gcc13 # for nvim-treesitter
        gnumake  # for fzf in nvim
        python313

        # LSPs
        bash-language-server
        lua-language-server
        basedpyright
        vscode-langservers-extracted
        nixd
    ];
}

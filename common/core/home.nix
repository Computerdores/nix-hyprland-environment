{ pkgs, username, ... }:
{
    imports = [
        ./dunst.nix
        ./fuzzel
        ./hypridle.nix
        ./hyprlock.nix
        ./hyprpaper.nix
        ./hyprshot.nix
        ./i3bar-hyprland
        ./xdg-user-dirs.nix
        ../programs/kitty.nix
        ../programs/firefox.nix
        ../programs/nvim
        ../programs/yazi.nix
        ../programs/bash
        ../programs/fastfetch.nix
        ../programs/spicetify.nix
        ../programs/signal-desktop.nix
    ];

    home = {
        inherit username;
        homeDirectory = "/home/${username}";

        packages = with pkgs; [
            imhex
        ];

        pointerCursor = {
            enable = true;
            name = "BreezeX-RosePine-Linux";
            package = pkgs.rose-pine-cursor;
            size = 24;
            gtk.enable = true;
        };
    };

    programs.discord.enable = true;

    # Let Home Manager install and manage itself.
    programs.home-manager.enable = true;
}

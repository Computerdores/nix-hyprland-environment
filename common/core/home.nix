{ pkgs, ... }:
{
    imports = [
        ./hyprlock.nix
        ./hyprpaper.nix
        ./i3bar-river
        ./fuzzel
        ./hypridle.nix
        ./dunst.nix
        ./hyprshot.nix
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

    home.packages = with pkgs; [
        imhex
    ];
}

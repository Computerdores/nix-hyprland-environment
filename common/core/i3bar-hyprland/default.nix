{ config, inputs, pkgs, system, ... }:
{
    home.packages = [ inputs.i3bar-hyprland.packages.${system}.default ];
    home.file."${config.xdg.configHome}/i3bar-hyprland/config.toml" = {
        enable = true;
        source = ./config.toml;
    };
}

{ ... }:
{
    imports = [
        ../../common/core/home.nix
        (import ../../common/core/hyprland {
            monitors = [
                {
                    output = "eDP-1";
                    mode = "preferred";
                    position = "0x0";
                    scale = "1";
                }
                {
                    output = "";
                    mode = "preferred";
                    position = "auto-right";
                    scale = "1";
                }
            ];
        })
        ./i3status-rust.nix
    ];
    home.stateVersion = "24.05";
}

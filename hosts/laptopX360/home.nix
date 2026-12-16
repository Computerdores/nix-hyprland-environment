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
                    scale = "auto";
                }
                # MP Screen
                {
                    output = "desc:Samsung Electric Company LS27D70xE HK7X701303";
                    mode = "3840x2160@60.00Hz";
                    position = "auto-right";
                    scale = "auto";
                }
            ];
        })
        ./i3status-rust.nix
    ];
    home.stateVersion = "24.05";
}

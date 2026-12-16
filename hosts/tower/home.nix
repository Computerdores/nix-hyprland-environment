{ ... }:
{
    imports = [
        ../../common/core/home.nix
        (import ../../common/core/hyprland {
            extraOnStart = ''
                hl.exec_cmd("thunderbird", { monitor = "HDMI-A-2", workspace = "1" });
                hl.exec_cmd("discord", { monitor = "HDMI-A-3", workspace = "11" });
            '';
            monitors = [
                {
                    output = "HDMI-A-2";
                    mode = "1920x1080@58"; # 58Hz is to make sure the "Broadcast RGB" property defaults to "Full" to avoid washed out colors on Intel ARC
                    position = "0x0";
                    scale = "1";
                }
                {
                    output = "HDMI-A-3";
                    mode = "1920x1080@58"; # 58Hz is to make sure the "Broadcast RGB" property defaults to "Full" to avoid washed out colors on Intel ARC
                    position = "auto-right";
                    scale = "1";
                }
                {
                    output = "";
                    mode = "preferred";
                    position = "auto-left";
                    scale = "1";
                }
            ];
            windowRules = [
                {
                    match.class = "discord";
                    workspace = "11";
                }
            ];
        })
        ./i3status-rust.nix
    ];
    home.stateVersion = "24.05";
}

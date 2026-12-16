{ ... }:
{
    programs.gamescope.enable = true;
    programs.steam = {
        enable = true;
        localNetworkGameTransfers.openFirewall = true;
    };
}

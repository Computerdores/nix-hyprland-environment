{ lib, pkgs, ... }:
{
    environment.systemPackages = with pkgs; [
        (lib.gtkEnablePortals pkgs pkgs.localsend)
    ];
    networking.firewall = {
        allowedUDPPorts = [ 53317 ];
        allowedTCPPorts = [ 53317 ];
    };
}

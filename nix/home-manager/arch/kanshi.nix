{ config, pkgs, ... }:
{

  services.kanshi = {
    enable = true;
    systemdTarget = "graphical-session.target";
    settings = [
      {
        profile.name = "docked";
        profile.outputs = [
          { criteria = "eDP-1"; status = "disable"; }
          {
            criteria = "HDMI-A-1";
            status = "enable";
            mode = "1920x1080@60Hz";
            position = "0,0";
          }
        ];
        profile.exec = [
          "swaymsg output HDMI-A-1 subpixel rgb scale_filter smart allow_tearing on"
        ];
      }

      {
        profile.name = "laptop-only";
        profile.outputs = [
          {
            criteria = "eDP-1";
            status = "enable";
            mode = "1920x1080@60Hz";
          }
        ];
        profile.exec = [
          "swaymsg output eDP-1 subpixel rgb scale_filter smart allow_tearing on"
        ];

      }
    ];
  };
}

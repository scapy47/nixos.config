{ pkgs, ... }:

{

  services.greetd = {
    enable = true;
     # settings = {
     #   default_session = {
     #     command = "${pkgs.greetd}/bin/agreety --cmd niri-session";
     #   };
     # };
  };

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      cursor = {
          theme = "Bibata-Modern-Ice";
          size = 24;
          path = pkgs.bibata-cursors;
      };
      output.scale = 1;
    };
  };

  services.upower.enable = true;
  services.libinput.enable = true;

  xdg = {
    portal = {
      enable = true;
      extraPortals = [
        pkgs.xdg-desktop-portal-gnome
        pkgs.xdg-desktop-portal-gtk
      ];
      config = {
        common = {
          default = [ "umbriel" "gtk" ];
          "org.freedesktop.impl.portal.FileChooser" = [ "gnome" ];
        };
      };
    };
  };

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber = {
      enable = true;
    };
  };

  services.oo7.enable = true;

  services.flatpak = {
    enable = true;
  };

  services.gvfs.enable = true;

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.umbriel = {
    enable = true;
  };

  programs.noctalia = {
    enable = true;
  };

  programs.gamemode.enable = true;

  systemd.user.services.polkit-agent = {
    description = "PolicyKit Agent";
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    wantedBy = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };

  environment.systemPackages = with pkgs; [
    bibata-cursors
    wezterm
    mpv
    nautilus
    btop
  ];

}

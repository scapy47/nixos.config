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
      extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
      enable = true;
      config = {
        Umbriel = {
          default = [ "umbriel" "gnome" "gtk" ];
          "org.freedesktop.impl.portal.FileChooser" = [ "gnome" "gtk" ];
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

  environment.systemPackages = with pkgs; [
    bibata-cursors
    wezterm
    mpv
    nautilus
  ];

}

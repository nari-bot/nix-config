{ den, lib, ... }:
{
  den.aspects.desktop.plasmaBigscreen = {
    nixos =
      { pkgs, ... }:
      {
        programs.kdeconnect.enable = true;

        environment.systemPackages = with pkgs; [ kdePackages.plasma-bigscreen ];

        services.displayManager.sessionPackages = [ pkgs.kdePackages.plasma-bigscreen ];
      };

    homeManager = { pkgs, ... }: {
      home.file.".config/plasma-bigscreen/kwin/kwinrc".text = ''
        [Wayland]
        InputMethod=${pkgs.kdePackages.plasma-keyboard}/share/applications/org.kde.plasma.keyboard.desktop
        VirtualKeyboardMode=2
      '';
    };
  };
}

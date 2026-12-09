{ den, lib, ... }:
{
  den.aspects.desktop.plasmaBigscreen = {
    nixos =
      { pkgs, ... }:
      {
        programs.kdeconnect.enable = true;

        environment.systemPackages = with pkgs; [ kdePackages.plasma-bigscreen ];

        services.displayManager = {
          sessionPackages = [ pkgs.kdePackages.plasma-bigscreen ];
          defaultSession = lib.mkForce "plasma-bigscreen-wayland";
        };

        environment.etc."xdg/kwinrc".text = ''
          [Wayland]
          InputMethod[$i]=${pkgs.kdePackages.plasma-keyboard}/share/applications/org.kde.plasma.keyboard.desktop
          VirtualKeyboardMode[$i]=2
        '';
      };
  };
}

{ den, ... }:
{
  den.aspects.services.wayvnc = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [ pkgs.wayvnc ];
      security.pam.services.wayvnc.enable = true;
    };
  };
}

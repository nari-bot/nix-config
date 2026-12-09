{ den, ... }:
{
  den.aspects.services.wayvncClient = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [ pkgs.remmina ];
    };
  };
}

{ den, ... }:
{
  den.aspects.services.wayvncClient = {
    homeManager = {
      services.remmina.enable = true;
    };
  };
}

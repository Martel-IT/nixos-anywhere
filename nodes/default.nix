{
  nixosSystem,
  disko 
}:
let
  mkNode = system: config: nixosSystem {
    inherit system;
    modules = [
      disko.nixosModules.disko
      config
    ];
  };
in {
  nixosConfigurations = {
    aarch64-linux = mkNode "ec2-aarch64" ./ec2-aarch64/configuration.nix;
    x86_64-linux = mkNode "ec2-x86_64" ./ec2-x86_64/configuration.nix;
    devm = mkNode "aarch64-linux" ./devm/configuration.nix;
  };
}
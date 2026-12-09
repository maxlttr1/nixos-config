{
  lib,
  config,
  pkgs,
  ...
}:

{
  options.custom.devenv.enable = lib.mkEnableOption "Enable Devenv shell";

  config = lib.mkIf config.custom.devenv.enable {
    home.packages = with pkgs; [
      devenv
    ];

    home.shellAliases = {
      "dv" = "devenv --from github:maxlttr1/nixos-config";
      "dv python" = "devenv --from github:maxlttr1/nixos-config -P python shell";
    };
  };
}

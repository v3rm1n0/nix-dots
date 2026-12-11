{ inputs, ... }: {
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (config.userOptions) username;
    in
    {

      options.mods.apps.comms.enable = lib.mkEnableOption "Enables communication module";

      config = lib.mkIf config.mods.apps.comms.enable {
        hjem.users.${username} = {
          packages = with pkgs; [
            gajim
            profanity
            inputs.sable-next.packages.${pkgs.stdenv.hostPlatform.system}.sable-desktop
            signal-desktop
            simplex-chat-desktop
            teamspeak6-client
            tutanota-desktop
            zoom-us
          ];
        };
      };
    };
}

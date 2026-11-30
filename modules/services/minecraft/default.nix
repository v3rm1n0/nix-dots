{ inputs, ... }:
{
  flake.modules.nixos.default =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.mods.services.minecraft;
      lock = lib.importJSON ./mods.json;
      port = 25565;
      voicePort = 24454;

      # Generated from the Fabulously Optimized mrpack, filtered by Modrinth's
      # per-project server_side metadata (the pack index marks every client-only
      # render mod as server-required, which would crash a dedicated server).
      mods = lib.listToAttrs (
        map (
          mod:
          lib.nameValuePair "mods/${mod.name}.jar" (
            pkgs.fetchurl {
              inherit (mod) url;
              hash = "sha512:${mod.sha512}";
            }
          )
        ) lock.mods
      );
    in
    {
      imports = [ inputs.nix-minecraft.nixosModules.minecraft-servers ];

      options.mods.services.minecraft = {
        server.enable = lib.mkEnableOption "Fabric Minecraft server (Fabulously Optimized base) reachable over Tailscale";
        client.enable = lib.mkEnableOption "Tailscale client for joining the Minecraft server";
      };

      config = lib.mkMerge [
        (lib.mkIf (cfg.server.enable || cfg.client.enable) {
          services.tailscale.enable = true;
        })

        (lib.mkIf cfg.server.enable {
          nixpkgs.overlays = [ inputs.nix-minecraft.overlay ];

          services.minecraft-servers = {
            enable = true;
            eula = true;
            servers.fabulously-optimized = {
              enable = true;
              package = pkgs.fabricServers."fabric-${lib.replaceStrings [ "." ] [ "_" ] lock.minecraft}".override {
                loaderVersion = lock.fabricLoader;
                # The textile wrapper ignores the vanilla javaVersion and defaults to nixpkgs' jre_headless (21)
                jre_headless = pkgs.jdk25_headless;
              };
              jvmOpts = "-Xms2G -Xmx4G";
              serverProperties = {
                server-port = port;
                motd = "Fabulously Optimized ${lock.fabulouslyOptimized}";
                difficulty = "normal";
                max-players = 10;
                white-list = false;
              };
              symlinks = mods;
              files."config/terralith.json".value = {
                config_version = 1;
                modules = {
                  custom_structures = true;
                  fog_tweaks = true;
                  intro_message = true;
                  skylands = false;
                  terrain_slabs = true;
                  vanilla_stone_gen = false;
                  recipe_changes = false;
                };
              };
            };
          };

          # Block suspend from any source (logind, hypridle, the shell) while the server is up
          systemd.services.minecraft-sleep-inhibit = {
            description = "Prevent suspend while the Minecraft server is running";
            bindsTo = [ "minecraft-server-fabulously-optimized.service" ];
            after = [ "minecraft-server-fabulously-optimized.service" ];
            wantedBy = [ "minecraft-server-fabulously-optimized.service" ];
            serviceConfig.ExecStart = "${pkgs.systemd}/bin/systemd-inhibit --what=sleep:idle:handle-lid-switch --who=minecraft --why='Minecraft server running' --mode=block ${pkgs.coreutils}/bin/sleep infinity";
          };

          # Only expose the server inside the tailnet
          networking.firewall.interfaces.${config.services.tailscale.interfaceName} = {
            allowedTCPPorts = [ port ];
            allowedUDPPorts = [ voicePort ];
          };
        })
      ];
    };
}

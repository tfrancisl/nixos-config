{
  pkgs,
  config,
  ...
}:
let
  inherit (config.acme.core) username;
in
{
  hjem.users.${username} = {
    packages = [
      (pkgs.discord.override {
        # must be true: since 1.0.171 nixpkgs only points Discord at its
        # store modules (build_info.json localModulesRoot) when this is set,
        # otherwise launch fails with "Cannot find module 'discord_desktop_core'"
        # (NixOS/nixpkgs#596428, patched with tack until it hits unstable)
        disableUpdates = true;
        withTTS = false;
        enableAutoscroll = true;
      })
    ];
    xdg.config.files = {
      "discord/settings.json".source = ./settings.json;
    };
  };
}

{
  pkgs,
  lib,
  config,
  ...
}: {
  config = lib.mkIf config.nix.enable {
    lsp.servers.nil_ls = {
      enable = true;
    };
    extraPackages = with pkgs; [nil];
  };
}

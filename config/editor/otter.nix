{
  config,
  lib,
  ...
}: let
  langs =
    (lib.optionals (config.cpp.enable) ["c" "cpp"])
    ++ (lib.optional (config.python.enable) "python")
    ++ (lib.optional (config.lua.enable) "lua")
    ++ (lib.optional (config.yaml.enable) "yaml")
    ++ (lib.optional (config.nix.enable) "nix")
    ++ (lib.optional (config.tex.enable) "tex");
  langs-lua-array = "{${builtins.foldl' (str: lang:
    (
      if str != ""
      then str + ", "
      else str
    )
    + lang) ""
  langs}}";
in {
  plugins.otter = {
    enable = true;
    settings = {
      handle_leading_whitespace = true;
    };

    luaConfig.post =
      /*
      lua
      */
      ''
        require("otter").activate(${langs-lua-array})
      '';
  };
}

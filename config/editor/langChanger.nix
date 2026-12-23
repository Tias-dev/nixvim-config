{
  lib,
  config,
  inputs',
  pkgs,
  ...
}: {
  options.langChanger = {
    enable = lib.mkEnableOption "Automatic lang switch in insert mode";
    preset = lib.mkOption {
      type = lib.types.enum ["niri" "umbriel" "custom"];
      description = "Ready preset to use, for default 'custom' you need to define all rules";
      default = "custom";
    };
    rules = {
      getCurrentLayout = lib.mkOption {
        type = lib.types.str;
        description = "Bash script to fetch current unique layout id(int or string)";
      };
      setLayout = lib.mkOption {
        type = lib.types.str;
        description = "Bash script to set layout. Layout id is given by last word";
      };
      defaultLayoutId = lib.mkOption {
        type = lib.types.str;
        description = "Layout id is used when previous layout id is not set";
      };
    };
  };

  config = lib.mkIf config.langChanger.enable {
    extraPlugins = [
      inputs'.tias-nixpkgs.packages.xkbswitch
    ];
    extraPackages = with pkgs; [gawk gnugrep jq coreutils];
    langChanger.rules = lib.mkIf (config.langChanger.preset != "custom") (
      lib.mkDefault {
        getCurrentLayout =
          if config.langChanger.preset == "niri"
          then "niri msg keyboard-layouts | grep '*' | awk '{print $2}' | tr -d '\\n'"
          else if config.langChanger.preset == "umbriel"
          then "umbriel keyboard-layouts --json | jq '.current_index + 1' | tr -d '\\n'"
          else throw "Undefined not custom preset: " + config.langChanger.preset;
        setLayout =
          if config.langChanger.preset == "niri"
          then "niri msg action switch-layout"
          else if config.langChanger.preset == "umbriel"
          then "umbriel msg keyboard-layout-set"
          else throw "Undefined not custom preset: " + config.langChanger.preset;
        defaultLayoutId =
          if config.langChanger.preset == "niri"
          then "0"
          else if config.langChanger.preset == "umbriel"
          then "1"
          else throw "Undefined not custom preset: " + config.langChanger.preset;
      }
    );

    extraConfigLua = let
      inherit (config.langChanger.rules) defaultLayoutId getCurrentLayout setLayout;
      plugConfig = {
        custom_layout_rules = {
          user_us_layout_variation = defaultLayoutId;
          get_current_layout = lib.nixvim.mkRaw ''
            function ()
              return vim.fn.system("${getCurrentLayout}")
            end
          '';
          set_layout = lib.nixvim.mkRaw ''
            function (layout)
              if not layout then layout = ${defaultLayoutId} end
              vim.fn.system("${setLayout} " .. layout)
            end
          '';
        };
      };
    in ''
      require("xkbswitch").setup(${lib.nixvim.toLuaObject plugConfig})
    '';
  };
}

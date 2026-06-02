{
  flake.modules.homeManager.shell = {pkgs, ...}: {
    home.packages = with pkgs; [
      zoxide
      nix-your-shell
      fzf
    ];

    programs = {
      fish = {
        enable = true;
        interactiveShellInit = ''
          set fish_greeting
          set -g fish_key_bindings fish_vi_key_bindings
          starship init fish | source
          fzf --fish | source
          nix-your-shell fish | source
          export EDITOR=nvim
        '';
      };

      starship = {
        enable = true;
        enableFishIntegration = true;
        enableInteractive = true;
        enableTransience = true;
      };

      fzf = {
        enableFishIntegration = true;
      };

      direnv = {
        enable = true;
        enableFishIntegration = true;
        enableBashIntegration = true;
        nix-direnv.enable = true;
      };
    };
  };
}

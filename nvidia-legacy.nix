{
  flake.modules.nixos.nvidia-legacy =
    { pkgs, ... }:
    {
      # NVIDIA Quadro M2000 (Maxwell / GM206)
      # Maxwell-era GPUs do NOT support open kernel modules — must use proprietary.
      hardware = {
        graphics = {
          enable = true;
        };
        nvidia = {
          open = false;
          nvidiaSettings = true;
          modesetting.enable = true;
        };
      };

      services.xserver = {
        enable = true;
        videoDrivers = [ "nvidia" ];
        xkb = {
          layout = "us";
          variant = "";
        };
      };

      environment.systemPackages = with pkgs; [
        vulkan-tools
      ];
    };
}

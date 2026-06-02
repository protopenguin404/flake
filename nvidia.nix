{
  flake.modules.nixos.nvidia =
    { pkgs, ... }:
    {
      hardware = {
        graphics = {
          enable = true;
          enable32Bit = true;
          extraPackages = with pkgs; [
            egl-wayland
            nvidia-vaapi-driver
          ];
        };
        nvidia = {
          open = true;
          nvidiaSettings = true;
          modesetting.enable = true;
        };
      };

      services.xserver = {
        enable = true;
        videoDrivers = [
          "nvidia"
        ];
        xkb = {
          layout = "us";
          variant = "";
        };
      };

      environment.systemPackages = with pkgs; [
        vulkan-tools
      ];

      environment.sessionVariables = {
        GBM_BACKEND = "nvidia-drm";
        __GLX_VENDOR_LIBRARY_NAME = "nvidia";
      };
    };
}

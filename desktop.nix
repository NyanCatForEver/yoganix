{
  pkgs,
  ...
}:

{
  # You can use any display manager and desktop environment you want.
  # However, I recommend using GDM as it has a virtual keyboard and touch support.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  environment.gnome.excludePackages = with pkgs; [
    gnome-console
  ];
  environment.systemPackages = with pkgs; [
    ptyxis
  ];

  services.flatpak.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
  services.printing.enable = true;
  hardware.graphics.extraPackages = [ pkgs.intel-vaapi-driver ];

  hardware.sensor.iio.enable = true;

  /*
  boot.plymouth = {
    enable = true;
    font = "${pkgs.inter}/share/fonts/truetype/InterVariable.ttf";
  };
  boot.kernelParams = [ "quiet" ];
  */
}

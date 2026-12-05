{
  ...
}:

{
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    settings.publish = {
      disable-publishing = false;
      publish-addresses = true;
    };
  };

  services.openssh.enable = true;
  programs.mosh.enable = true;
  environment.enableAllTerminfo = true;
}

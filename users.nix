{
  ...
}:

{
  users.users.nyan = {
    description = "Nyan";
    # You can change this password using 'passwd' or set it here.
    initialPassword = "ABCdef123";
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
    openssh.authorizedKeys.keys = [
      # Put your SSH public keys here.
    ];
  };

  users.users.root.openssh.authorizedKeys.keys = [
    # Put your SSH public keys here. You will need this for the initial setup.
  ];

  nix.settings.trusted-public-keys = [
    # Put your Nix public keys here for remote building
    "fednyan-1:bCiSYyO2TilONdBbhw+ReVT7chkCy/Rkan4hxR6jvA0="
  ];
}

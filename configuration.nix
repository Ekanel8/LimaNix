{ pkgs, prismlauncher, obsidian, ... }:
let
  obsidianPkgs = import obsidian {
    system = pkgs.system;
    config.allowUnfree = true;
  };
in
{
  ############ PKGS ############
  environment.systemPackages = with pkgs; [
    # nano (default)
    prismlauncher.packages.${pkgs.system}.prismlauncher
    shellcheck
    obsidianPkgs.obsidian
    javaPackages.compiler.temurin-bin.jre-25
    govc
    guestfs-tools
    qemu-utils
    containerlab
    opencode
    wireguard-tools
    openssl
    qimgv
    clapper
    seahorse
    smartmontools
    unoconv
    cloud-init
    dmidecode
    fortune
    wireshark
    czkawka
    jmespath
    imagemagick
    kubernetes
    minikube
    kdePackages.filelight
    todo
    traceroute
    keepassxc
    minicom
    tor-browser
    opentofu
    remmina
    dnsutils
    getent
    herdr
    packer
    terraform
    terraform-ls
    ansible
    git
    tree
    bash
    vim
    htop
    wget
    killall
    firefox
    wev
    tcpdump
    ffmpeg
    tlp
    acpi
    usbutils
    acpica-tools
    unzip
    brightnessctl
    nil
    nixd
    package-version-server
    discord
    kitty
    grim
    slurp
    xray
    jetbrains-mono
    font-awesome
    nerd-fonts.jetbrains-mono
    bibata-cursors
    wl-clipboard
    wl-clip-persist
    gnumake
    docker-compose
    go
    gcc
    ninja
    cmake
    python315
    zed-editor
    curlpp
    #vscode
    vagrant
    qemu
    virt-manager
    virt-viewer
    spice
    spice-gtk
    spice-protocol
    win-spice
  ];

  nix.settings = {
    extra-substituters = [
      "https://noctalia.cachix.org"
    ];

    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  ############ Systemd ############
  services.gnome.gnome-keyring.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  services.flatpak.enable = true;

  ############ Security ############
  security.pam.services.login.enableGnomeKeyring = true;

  ############ Interactions ############
  programs.noctalia.enable = true; # recommendedServices.enable = true;
  programs.hyprland.enable = true;
  programs.fish.enable = true;
  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };
  programs.gpu-screen-recorder.enable = true;
  programs.virt-manager.enable = true;
  virtualisation.docker = {
    enable = true;
    enableOnBoot = false;
  };
  virtualisation.libvirtd = {
    enable = true;
  };

  ############ Environment ############
  environment.variables = {
    QT_QPA_PLATFORMTHEME = "gtk3";
  };

  ############ System (Do not change) ############
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "25.05";
  services.logind.settings.Login.HandlePowerKey = "ignore";
  imports = [
    ./modules
    ./hardware-configuration.nix
  ];
}

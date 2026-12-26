{ config, pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    kernelPackages = pkgs.linuxPackages_latest;
  };

  networking = {
    hostName = "nixos";
    wireless.enable = true;
    networkmanager.enable = true;
  };

  hardware = {
    graphics.enable = true;

    nvidia = {
      modesetting.enable = true;
      powerManagement.enable = false;
      powerManagement.finegrained = false;
      open = false;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
    };

    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings.General = {
        Experimental = true;
        FastConnectable = true;
      };
      settings.Policy = {
        AutoEnable = true;
      };
    };
  };

  time.timeZone = "America/New_York";

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };
  };

  environment.sessionVariables = {
    NIX_SHELL_PRESERVE_PROMPT = 1;
    MOZ_ENABLE_WAYLAND = "1";
    QT_QPA_PLATFORMTHEME = "kde";
    # for deadkeys to work properly on Ghostty
    GTK_IM_MODULE = "simple";
  };

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    kate
    qrca
  ];
  # This allows dolphin to find app launchers also when running in a WM
  environment.etc."xdg/menus/applications.menu".source =
    "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

  security.rtkit.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."pippo" = {
    isNormalUser = true;
    shell = pkgs.zsh;
    description = "pippo";
    extraGroups = [
      "audio"
      "networkmanager"
      "video"
      "wheel"
    ];
  };

  programs.river-classic = {
    enable = true;
    xwayland.enable = false;
    extraPackages = with pkgs; [
      foot
      lswt
      swaylock
      swaybg
    ];
  };

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  programs.firefox = {
    enable = true;
    preferences = {
      "widget.use-xdg-desktop-portal.file-picker" = 0;
    };
  };

  programs.zsh = {
    enable = true;
    # These settings speed up zsh startup pergormance
    # config and compinit is done in ~/.zshrc
    enableCompletion = false;
    enableGlobalCompInit = false;
    autosuggestions.enable = false;
    syntaxHighlighting.enable = false;
  };

  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      zlib
      zstd
      stdenv.cc.cc
      curl
      openssl
      attr
      libssh
      bzip2
      libxml2
      acl
      libsodium
      util-linux
      xz
      systemd
    ];
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages =
    with pkgs;
    let
      # Unstable packages
      unstable = import <nixos-unstable> {
        config = {
          allowUnfree = true;
          # FIX: remove when Zotero is updated to version 11
          permittedInsecurePackages = [
            "firefox-esr-140-bin-unwrapped-140.17.0esr"
          ];
        };
      };

      # Custom packages
      boilertex = pkgs.callPackage /etc/nixos/custompkgs/boilertex.nix { };
      tgr = pkgs.callPackage /etc/nixos/custompkgs/tgr.nix { };
      toc = pkgs.callPackage /etc/nixos/custompkgs/toc.nix { };
    in
    [
      # DEVELOPMENT BASICS
      clang
      cmakeMinimal
      codeberg-cli
      gcc
      git
      github-cli
      gnumake
      sqlite
      tree-sitter
      uv

      # PROGRAMMING LANGUAGES
      babashka
      go
      jdk
      lua
      luarocks
      nodejs
      php
      phpPackages.composer
      python3
      zig

      # RUST
      rustc
      cargo
      cargo-nextest
      clippy
      rustfmt
      evcxr # rust repl

      # LSPs
      bash-language-server
      clang-tools # provides clangd
      clojure-lsp
      gopls
      jdt-language-server
      lua-language-server
      nixd
      nixfmt
      phpactor
      pyright
      ruff
      rust-analyzer
      texlab
      tinymist
      tombi
      vscode-css-languageserver
      vscode-json-languageserver
      zls

      # EDITORS
      emacs
      neovim
      vim
      vscode

      # LaTeX
      biber
      texliveFull

      # Others
      asciiquarium
      bat
      brightnessctl
      btop
      chromium
      diff-so-fancy
      dropbox
      dunst
      dysk
      easytag
      eza
      fastfetch
      fd
      file
      foot
      fzf
      ghostty
      gimp
      groff
      guitarix
      gvfs
      hunspell
      hunspellDicts.en_US
      hunspellDicts.it_IT
      hyphenDicts.en_US
      hyphenDicts.it_IT
      kdePackages.kcalc
      kdePackages.oxygen
      kdePackages.oxygen-icons
      kdePackages.partitionmanager
      kdePackages.yakuake
      lazygit
      libreoffice-qt
      networkmanagerapplet
      nix-init
      ntfs3g
      onefetch
      pandoc
      haskellPackages.pandoc-crossref
      pamixer
      papirus-icon-theme
      pavucontrol
      qpdf
      ripgrep
      ripgrep-all
      rsync
      sioyek
      speedtest-cli
      starship
      thunderbird
      tokei
      tldr
      tmux
      tradingview
      tuxguitar
      typst
      unzip
      vlc
      waybar
      wezterm
      whatsie
      wofi
      yazi
      zathura
      # zellij
      zip
      zoxide
      zsh

      # Unstable packages
      unstable.proton-vpn
      unstable.zoom-us
      unstable.zotero

      # Custom packages
      boilertex
      tgr
      toc
    ];

  fonts.packages = with pkgs; [
    culmus
    nerd-fonts.caskaydia-cove
    nerd-fonts.iosevka
    nerd-fonts.iosevka-term-slab
    nerd-fonts.mononoki
    nerd-fonts.ubuntu-mono
    nerd-fonts.terminess-ttf
  ];

  # SERVICES
  services = {
    blueman.enable = true;
    desktopManager.plasma6.enable = true;
    devmon.enable = true;
    displayManager.sddm.enable = true;
    gvfs.enable = true;
    libinput.enable = true;
    openssh.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      # jack.enable = true;
    };
    printing.enable = true;
    pulseaudio.enable = false;
    udisks2.enable = true;
    xserver = {
      enable = false;
      # xkb = {
      #   layout = "us";
      #   variant = "";
      # };
    };
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?
}

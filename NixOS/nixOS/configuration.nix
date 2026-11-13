{ inputs, config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      /etc/nixos/hardware-configuration.nix
      ./private.nix
      inputs.hyprland.nixosModules.default
    ];
  fileSystems = {
  "/".options = [ "compress=zstd" ];
  "/home".options = [ "compress=zstd" ];
  "/nix".options = [ "compress=zstd" "noatime" ];
  };

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages;

  networking.hostName = "mrtaichi-laptop";

  networking.networkmanager.enable = true;

  networking.firewall.enable = false;

  time.timeZone = "America/Mexico_City";

  services.xserver.enable = true;
  services.xserver.xkb = {
  layout = "us";
  variant = "altgr-intl";
  options = "grp:win_space_toggle";
  };

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

programs.nix-ld.enable = true;

  users.users.mrtaichi = {
    isNormalUser = true;
    extraGroups = [ "wheel" "libvirtd" "podman"]; # Enable ‘sudo’ for the user. Y VMs
    packages = with pkgs; [
        tree
        spotify
        anki-bin
        zip
        file
        remmina
        htop
      opencode
      go
      pyenv
      conda
      clojure
      leiningen
      pkgs.javaPackages.compiler.openjdk25
      maven
      bettercap
      burpsuite
      ettercap
      mitmproxy
      mubeng
      proxify
      proxychains
      redsocks
      rshijack
      zap
      firefox
      nmap
      rustscan
      albedo
      arjun
      atac
      brakeman
      cameradar
      cansina
      cariddi
      cf-hero
      chopchop
      commix
      crackql
      crlfsuite
      dalfox
      dismap
      dirstalk
      nomore403
      forbidden
      galer
      gau
      genzai
      gospider
      gotestwaf
      gowitness
      graphpython
      graphqlmaker
      graphqlmap
      graphw00f
      h2spec
      hakrawler
      python3Packages.hakuin
      hey
      http-server
      httpx
      jaeles
      jsubfinder
      jwt-hack
      katana
      kiterunner
      mantra
      mitmproxy2swagger
      monsoon
      nikto
      nomore403
      ntlmrecon
      offat
      photon
      plecost
      scraper
      slowlorust
      snallygaster
      subjs
      uddup
      urlfinder
      urx
      wad
      wappalyzergo
      webanalyze
      websecprobe
      whatweb
      wprecon
      wpscan
      wsrepl
      wuzz
      xcrawl3r
      xnlinkfinder
      xsubfind3r
      certinfo-go
      chrony
      clamav
      curl
      cyberchef
      dorkscout
      easyeasm
      exiflooter
      flashrom
      girsh
      gtfocli
      httpie
      hurl
      inetutils
      inxi
      iproute2
      iw
      lynx
      macchanger
      nano
      parted
      pwgen
      spyre
      utillinux
      wget
      xh
      xnldorker
      btop
      iftop
      iotop
      mosh
      shellz
      certinfo-go
      cifs-utils
      freerdp
      net-snmp
      nfs-utils
      ntp
      openssh
      openvpn
      samba
      step-cli
      wireguard-go
      wireguard-tools
      xrdp
      ipcalc
      netmask
      tmux
      zellij
      cabextract
      p7zip
      unrar
      unzip
      acltoolkit
      checkip
      ghunt
      ike-scan
      keepwn
      metasploit
      nbutools
      nerva
      nuclei
      nuclei-templates
      openrisk
      osv-scanner
      uncover
      traitor
      vuls
      mx-takeover
      ruler
      swaks
      trustymail
      agneyastra
      ghauri
      laudanum
      mongoaudit
      nosqli
      pysqlrecon
      sqlmap
      sqlmc
      braa
      onesixtyone
      snmpen
      baboossh
      sshchecker
      ssh-audit
      ssh-mitm
      teler
      waf-tester
      wafw00f
      cryptoscan
      mini-pqc
      pqc-bench
      pqcscan
      oshka
      trajan
      terrascan
      tfsec
      chain-bench
      witness
      davtest
      authoscope
      bruteforce-luks
      conpass
      crunch
      h8mail
      hashcat
      hashcat-utils
      hashdeep
      legba
      nasty
      ncrack
      nth
      pywhisker
      spearspray
      spraycharles
      thc-hydra
      truecrack
      exploitdb
      go-exploitdb
      keedump
      padre
      sploitscan
      lmp
      logmap
      aflplusplus
      feroxbuster
      ffuf
      gobuster
      honggfuzz
      radamsa
      regexploit
      scout
      ssdeep
      wfuzz
      zzuf
    ];
    shell = pkgs.zsh;
  };

  nixpkgs.config.allowUnfree = true;
   environment.systemPackages = with pkgs; [
       vim
       wget
       git
       pre-commit
       git-credential-oauth
       alacritty
       bluetui
       gh
       texlive.combined.scheme-full
     emacs
     wl-clipboard
     rofi
     hyprlock
     hyprshot
     hyprpaper
     waybar
     maestral
     inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
       gcc
       nodejs
       python3
     distrobox
       zerotierone
     pkgs.netbird-ui
   ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  services.cron = {
    enable = true;
    systemCronJobs = [
      "0 0 */14 * *  root  nix-collect-garbage -d"
    ];
  };

services.openssh = {
  enable = true;
  settings = {
    PasswordAuthentication = false;
    KbdInteractiveAuthentication = false;
    PermitRootLogin = "no";
    AllowUsers = [ "mrtaichi" ];
    MaxAuthTries = 3;
    PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
  };
};

  programs.zsh = {
    enable = true; # Enable Zsh
  ohMyZsh = {
    enable = true; # Enable Oh My Zsh
    plugins = [ "git" ]; # Add desired plugins
    # plugins = [ "git" "zsh-autosuggestions" "zsh-syntax-highlighting" ]; # Add desired plugins
    theme = "agnoster"; # Set your preferred theme (default: robbyrussell)
    };
  };

  users.defaultUserShell = pkgs.zsh; # Set Zsh as the default shell
  environment.shells = [ pkgs.zsh ]; # Add Zsh to available shells

  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  programs.hyprland = {
    enable = true;
    package = pkgs.hyprland;
    # make sure to also set the portal package, so that they are in sync
    portalPackage = pkgs.xdg-desktop-portal-hyprland;
  };

  environment.etc."xdg/hypr/hyprland.lua".text = ''
    -----------------
    ---- AUTOSTART ----
    -----------------
    
    hl.plugin.load("${pkgs.hyprlandPlugins.hy3}/lib/libhy3.so")
    
    hl.on("hyprland.start", function()
        hl.exec_cmd("hyprpaper")
        hl.exec_cmd("waybar")
        hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
        hl.exec_cmd("dropbox start")
        hl.exec_cmd("gnome-keyring-daemon --start --components=secrets,pkcs11,ssh")
    end)
    
    ----------------
    ---- MONITORS ----
    ----------------
    
    hl.monitor({
        output = "HDMI-A-1",
        mode = "preferred",
        position = "auto-up",
        scale = 1,
        mirror = "eDP-1",
    })
    
    hl.monitor({
        output = "",
        mode = "highres",
        position = "auto",
        scale = "auto",
    })
    
    -------------------
    ---- MY PROGRAMS ----
    -------------------
    
    local terminal = "alacritty"
    local menu = "~/.config/rofi/launchers/type-1/launcher.sh"
    
    -----------------------------
    ---- ENVIRONMENT VARIABLES ----
    -----------------------------
    
    hl.env("XCURSOR_SIZE", "24")
    hl.env("HYPRCURSOR_SIZE", "24")
    
    -----------------------
    ---- LOOK AND FEEL ----
    -----------------------
    
    hl.config({
        general = {
            gaps_in = 3,
            gaps_out = 5,
            border_size = 1,
            col = {
                active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
                inactive_border = "rgba(595959aa)",
            },
            resize_on_border = false,
            allow_tearing = false,
            layout = "hy3",
        },
        decoration = {
            rounding = 10,
            rounding_power = 2,
            active_opacity = 1.0,
            inactive_opacity = 1.0,
            shadow = {
                enabled = true,
                range = 4,
                render_power = 3,
                color = 0xee1a1a1a,
            },
            blur = {
                enabled = true,
                size = 3,
                passes = 1,
                vibrancy = 0.1696,
            },
        },
        animations = {
            enabled = true,
        },
        dwindle = {
            preserve_split = true,
        },
        master = {
            new_status = "master",
        },
        misc = {
            force_default_wallpaper = -1,
            disable_hyprland_logo = false,
        },
        input = {
            kb_layout = "us",
            kb_variant = "intl",
            kb_model = "",
            kb_options = "",
            kb_rules = "",
            follow_mouse = 1,
            sensitivity = 0.5,
            touchpad = {
                natural_scroll = false,
            },
        },
    })
    
    hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
    hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
    hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
    hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
    hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
    
    hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
    hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
    hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
    hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
    hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
    hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
    hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
    hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
    hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
    hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
    hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
    hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
    hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
    hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
    hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
    hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
    hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })
    
    hl.gesture({
        fingers = 3,
        direction = "horizontal",
        action = "workspace",
    })
    
    hl.device({
        name = "epic-mouse-v1",
        sensitivity = -0.5,
    })
    
    -------------------
    ---- KEYBINDINGS ----
    -------------------
    
    local mainMod = "SUPER"
    
    hl.bind("Print", hl.dsp.exec_cmd("hyprshot -m region"))
    hl.bind("SHIFT + Print", hl.dsp.exec_cmd("hyprshot -m output -m active -o ~/Pictures"))
    
    hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("hyprlock"))
    hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
    hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close())
    hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit"))
    hl.bind(mainMod .. " + SHIFT + space", hl.dsp.window.float({ action = "toggle" }))
    hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
    hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
    hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("emacs"))
    
    for i = 1, 10 do
        local key = i % 10
        hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
        hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
    end
    
    hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
    
    hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
    hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
    
    hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
    hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
    hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
    hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
    hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
    hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })
    
    hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
    hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
    hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
    hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
    
    local hy3 = hl.plugin.hy3
    
    if hy3 then
        hl.bind(mainMod .. " + H", hy3.move_focus("l"))
        hl.bind(mainMod .. " + L", hy3.move_focus("r"))
        hl.bind(mainMod .. " + K", hy3.move_focus("u"))
        hl.bind(mainMod .. " + J", hy3.move_focus("d"))
    
        hl.bind(mainMod .. " + S", hy3.make_group("tab"))
    
        hl.bind(mainMod .. " + SHIFT + H", hy3.move_window("l"))
        hl.bind(mainMod .. " + SHIFT + L", hy3.move_window("r"))
        hl.bind(mainMod .. " + SHIFT + K", hy3.move_window("u"))
        hl.bind(mainMod .. " + SHIFT + J", hy3.move_window("d"))
    end
    
    ------------------------------
    ---- WINDOWS AND WORKSPACES ----
    ------------------------------
    
    hl.window_rule({
        name = "suppress-maximize-events",
        match = { class = ".*" },
        suppress_event = "maximize",
    })
    
    hl.window_rule({
        name = "fix-xwayland-drags",
        match = {
            class = "^$",
            title = "^$",
            xwayland = true,
            float = true,
            fullscreen = false,
            pin = false,
        },
        no_focus = true,
    })
    
    hl.window_rule({
        name = "move-hyprland-run",
        match = { class = "hyprland-run" },
        move = "20 monitor_h-120",
        float = true,
    })
  '';

security.wrappers.Hyprland.enable = false;

  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  services.spice-vdagentd.enable = true;

  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;

virtualisation.podman = {
  enable = true;
  dockerCompat = true;
};

services.netbird.enable = true;

services.tailscale.enable = true;

}

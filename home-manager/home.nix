{ pkgs, pkgs-unstable, ... }:
let
  imports = map (x: ../applications + x) [
    /git.nix
    /zsh.nix
    /fzf.nix
    /aerospace/aerospace.nix
    /raycast/raycast.nix
    /ssh/ssh.nix
    /go.nix
    /ollama.nix
    /aws/aws.nix
    # /restic/restic.nix
    /yazi/yazi.nix # terminal file browser
  ];

in
{
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  inherit imports;

  xdg.enable = true;
  home = {
    username = "jan";
    homeDirectory = "/Users/jan";
    sessionVariables = {
      EDITOR = "nvim";
      PAGER = "bat -p";
      VISUAL = "nvim";
      LANG = "en_US.UTF-8";
      SSH_AUTH_SOCK = "$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock";
    };
    packages = with pkgs; [
      # Command Line
      age # encryption tool
      asciinema
      asciinema-agg
      atac # postman like cli tool
      btop
      gdu # graphic du
      # hygg # nice file reader for pdf's etc.
      jujutsu
      nmap
      nodejs
      # restic
      # pkgs-oldstable.resticprofile
      ripgrep
      ripgrep-all
      skopeo
      # smassh # monkeytype like
      sshpass
      tlrc # tldr
      tmux
      ueberzugpp # allowes drawing images in terminal
      viddy # alternate watch command
      watch
      wget
      # Nix
      nixd # lsp
      nixfmt
      nvd # package version diff tool
      niv # dependency manager for Nix projects
      # Desktop apps
      pkgs-unstable.freetube # private youtube client
      # vscode
      # obsidian
      # mpv
      # Tex
      pympress
      texliveFull
      wireshark
      # Devops
      devbox
      gh
      pkgs-unstable.awscli2
      # K8s
      pkgs-unstable.kind
      pkgs-unstable.krew
      pkgs-unstable.kubectl
      pkgs-unstable.kubernetes-helm
      pkgs-unstable.kustomize
      pkgs-unstable.kubectl-convert
      pkgs-unstable.operator-sdk
      pkgs-unstable.stern
      pkgs-unstable.velero
      # Coding
      gnumake
      rustup
      shellcheck
    ];
  };

  programs = {
    neovim = {
      enable = true;
      viAlias = true;
      vimAlias = true;
      initLua = ''
        vim.opt.clipboard:append({'unnamedplus'})
      '';
    };
    nix-index = {
      # Prebuilt database from nix-index-database
      enable = true;
      enableZshIntegration = true;
    };
    # comma (nix-shell wrapper) using the prebuilt nix-index database
    nix-index-database.comma.enable = true;
  };

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.05";
}

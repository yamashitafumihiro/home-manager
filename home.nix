{ pkgs, ... }:
{
  home.username = "fumi";
  home.homeDirectory = "/home/fumi";

  home.packages = with pkgs; [
    home-manager
    ripgrep
    fd
    fzf
    bat
    eza
    jq
    tig
    ghq
    gh
    lazygit
  ];

  programs.git = {
    enable = true;
    settings = {
      user.name = "yamashitafumihiro";
      user.email = "fumiwata2000@gmail.com";
      init.defaultBranch = "main";
      pull.rebase = true;
    };
  };

  programs.zsh = {
    enable = true;
    initContent = ''
      . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
    '';
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };


  home.stateVersion = "24.05";

  # PATHの先頭にNixのprofileを持ってくる
  home.sessionPath = [
    "$HOME/.nix-profile/bin"
  ];
}

# macOS-only settings.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  tmuxTerminfo = pkgs.runCommand "tmux-256color.terminfo" { } ''
    ${pkgs.ncurses}/bin/infocmp -x -A ${pkgs.ncurses}/share/terminfo tmux-256color > $out
  '';
in
{
  home.packages = with pkgs; [
    coreutils # GNU ls etc., so zsh aliases work the same as on Linux
    ncurses # tmux-256color terminfo, which macOS doesn't ship
  ];

  # macOS's zsh uses the system ncurses, which can't read Nix's compiled
  # tmux-256color, so zle mishandles keys like Backspace inside tmux. Compile it
  # with the system tic into ~/.terminfo, which both ncurses versions read.
  home.activation.tmuxTerminfo = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run /usr/bin/tic -x -o "$HOME/.terminfo" ${tmuxTerminfo}
  '';

  home.sessionVariables.TERMINFO_DIRS = "${config.home.profileDirectory}/share/terminfo:/usr/share/terminfo";

  # Written on every switch. Dock changes show after `killall Dock`.
  targets.darwin.defaults = {
    NSGlobalDomain = {
      ApplePressAndHoldEnabled = false; # key repeat instead of the accent menu
      KeyRepeat = 2; # 30 ms, the fastest the UI allows
      InitialKeyRepeat = 15; # 225 ms
    };
    "com.apple.dock" = {
      autohide = true;
      autohide-delay = 0.0;
      autohide-time-modifier = 0.0;
      tilesize = 35;
      size-immutable = true;
    };
    "com.apple.screencapture".disable-shadow = true;
  };

  # macOS runs its own ssh-agent via launchd; store passphrases in Keychain.
  programs.ssh.settings."*".UseKeychain = "yes";
}

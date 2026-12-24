# zsh, prompt, terminal and other small configs. zsh itself is the system one
# (it's the login shell); only its config is managed here.
{
  config,
  lib,
  pkgs,
  dotfiles,
  ...
}:
let
  link = path: config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${path}";
in
{
  home.packages = [ pkgs.starship ];

  # zsh won't create HISTFILE's directory, and history is silently lost without it.
  home.activation.zshHistoryDir = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p "${config.xdg.dataHome}/zsh"
  '';

  # zshenv sets ZDOTDIR, and child shells (tmux panes, scripts) inherit it, so
  # they look for zshenv there instead of in ~.
  home.file.".zshenv".source = link "zsh/zshenv";
  xdg.configFile."zsh/.zshenv".source = link "zsh/zshenv";
  xdg.configFile."zsh/.zshrc".source = link "zsh/zshrc";
  xdg.configFile."starship.toml".source = link "starship/starship.toml";
  xdg.configFile."ghostty/config".source = link "ghostty/config";
  home.file.".prettierrc".source = link "prettier/prettierrc.json";

  # Claude Code writes settings.json itself (e.g. /model), so it's a live link.
  home.file.".claude/settings.json".source = link "claude/settings.json";
  home.file.".claude/CLAUDE.md".source = link "claude/CLAUDE.md";
  xdg.configFile."ccstatusline/settings.json".source = link "ccstatusline/settings.json";
  xdg.configFile."ccstatusline/subagents.mjs".source = link "ccstatusline/subagents.mjs";
  # settings.json points the local plugin marketplace here, the same path on
  # every machine whatever the checkout location.
  home.file.".claude/dotfiles-marketplace".source = link "claude";

  # Keys are added to the agent on first use (one passphrase prompt per
  # session). The agent itself is per-OS: see linux.nix / darwin.nix.
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    # Machine-specific hosts (not in the repo).
    includes = [ "config.local" ];
    settings."*".AddKeysToAgent = "yes";
  };
}

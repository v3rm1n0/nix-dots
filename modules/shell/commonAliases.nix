_: {
  flake.lib.commonAliases = {
    la = "eza -lah";
    ls = "eza";
    tree = "eza --tree --git-ignore";

    vi = "nvim";
    vim = "nvim";
    ff = "fastfetch";

    ga = "git add";
    gc = "git commit -m";
    gcfu = "git commit -m 'Updated Flake'";

    os = "nh os switch -a -f $HOME/dotfiles/default.nix $(hostname)";
    ou = "env -C $HOME/dotfiles/.tack GITHUB_TOKEN=$(gh auth token) tack update && nh os switch -a -f $HOME/dotfiles/default.nix $(hostname)";

    cat = "bat";
    man = "batman";
  };
}

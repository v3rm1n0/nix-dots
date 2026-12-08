_: {
  flake.modules.nixos.default = {
    nix.settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      fallback = true;
      connect-timeout = 5;
      trusted-users = [
        "root"
        "v3rm1n"
      ];
      extra-substituters = [
        "https://cache.nixos-cuda.org"
        "https://devenv.cachix.org"
        "https://zed-industries.cachix.org"
        "https://hyprland.cachix.org"
        "https://vicinae.cachix.org"
        "https://noctalia.cachix.org"
        "https://cache.manic.systems"
      ];
      extra-trusted-public-keys = [
        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
        "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw="
        "zed-industries.cachix.org-1:QW3RoXK0Lm4ycmU5/3bmYRd3MLf4RbTGPqRulGlX5W0="
        "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
        "vicinae.cachix.org-1:1kDrfienkGHPYbkpNj1mWTr7Fm1+zcenzgTizIcI3oc="
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
      ];
    };
  };
}

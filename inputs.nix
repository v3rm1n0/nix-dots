let
  rawInputs = import ./.tack;
  # flake-parts hands `self` to modules; without a flake it must be the final
  # outputs plus an outPath, so tie the knot here.
  inputs = rawInputs // {
    self = outputs // {
      outPath = ./.;
    };
  };
  outputs = inputs.flake-parts.lib.mkFlake { inherit inputs; } {
    imports = [
      (inputs.import-tree ./assets)
      (inputs.import-tree ./hosts)
      (inputs.import-tree ./modules)
    ];
  };
in
outputs

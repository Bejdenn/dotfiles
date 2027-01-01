{ self, ... }:
{
  perSystem =
    { pkgs, ... }:
    {
      formatter = pkgs.nixfmt-tree;

      checks.formatting =
        pkgs.runCommand "check-formatting" { nativeBuildInputs = [ pkgs.nixfmt-tree ]; }
          ''
            cp -r --no-preserve=mode ${self} source
            treefmt --ci --tree-root source --walk filesystem
            touch $out
          '';
    };
}

{
  pkgs,
  ...
}:

{
  packages = with pkgs; [
    nixfmt
    prettier
    vscode-json-languageserver
  ];

  languages.nix.enable = true;
  languages.nix.lsp.package = pkgs.nil;
}

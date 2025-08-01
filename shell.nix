# Development shell for merlint - use this instead of building directly
# Usage: nix-shell shell.nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    ocaml
    dune_3
    opam
  ] ++ (with pkgs.ocamlPackages; [
    findlib
    yojson
    cmdliner
    merlin
    re
    fpath
    logs
    fmt
    astring
    sexplib0
    parsexp
    ppxlib
    alcotest
    utop
    ocaml-lsp
  ]);

  shellHook = ''
    echo "Merlint development environment"
    echo "The package has ppxlib compatibility issues with current nixpkgs"
    echo "Use 'opam install . --deps-only && dune build' to build"
    echo "Or try: dune build --profile dev"
  '';
}
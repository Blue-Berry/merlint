#!/bin/bash
set -e

echo "Testing Nix build..."
nix-build -E 'with import <nixpkgs> {}; ocamlPackages.callPackage ./default.nix {}' 2>&1 | tee build.log

if [ $? -eq 0 ]; then
    echo "Build successful!"
    ls -la result/
else
    echo "Build failed. Check build.log for details."
    tail -50 build.log
fi
# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# rivet's palettes: `nix run .#generate-palette` writes sass/_palette.scss,
# templates/scheme-names.html and templates/theme-check.html from every
# twinight scheme (see lib/palette.nix). Sites pick one with extra.rivet.theme.
# `nix flake check` fails if any of them is stale.
{ inputs, lib, ... }:

let
  generated = import ../lib/palette.nix {
    inherit lib;
    inherit (inputs.twinight.lib) base24;
  };

  files = {
    "sass/_palette.scss" = generated.scss;
    "templates/scheme-names.html" = generated.names;
    "templates/theme-check.html" = generated.check;
  };
in
{
  perSystem =
    { pkgs, ... }:

    let
      store = lib.mapAttrs (path: text: pkgs.writeText (baseNameOf path) text) files;
    in
    {
      packages.generate-palette = pkgs.writeShellApplication {
        name = "generate-palette";

        runtimeInputs = [ pkgs.coreutils ];

        text = ''
          root="''${1:-.}"
        ''
        + lib.concatStrings (
          lib.mapAttrsToList (path: file: ''
            mkdir -p "$root/${dirOf path}"
            install -m 644 ${file} "$root/${path}"
            echo "Generated $root/${path}"
          '') store
        );
      };

      checks.palette = pkgs.runCommand "rivet-palette-up-to-date" { } (
        lib.concatStrings (
          lib.mapAttrsToList (path: file: ''
            diff -u ${../. + "/${path}"} ${file} \
              || { echo "${path} is stale: run \`nix run .#generate-palette\`"; exit 1; }
          '') store
        )
        + "touch $out\n"
      );
    };
}

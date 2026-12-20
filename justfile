# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

dev := if env("IN_NIX_SHELL", "") == "" { "nix develop --command " } else { "" }

default:
    @just --list

fmt:
    nix fmt

check:
    nix flake check

# Update the pins (tack): all, or the ones named, like `just update nixpkgs`
update *names:
    {{ dev }}tack update {{ names }}

# Show which pins have newer upstream revisions
look:
    {{ dev }}tack look

# Run any other tack command
tack *args:
    {{ dev }}tack {{ args }}

palette:
    nix run .#generate-palette

# The website (site/, rivet.red-oxide.org) builds with the Zola in the `site`
# dev shell; CI checks it is the version Cloudflare Pages builds with.
# site/themes/rivet is a link to this repository, so the site shows the theme
# as it is in the working tree.
zola := "nix develop .#site --command zola --root site"

# Serve the website at http://127.0.0.1:1111, rebuilding on changes
site-serve:
    {{ zola }} serve

# Build the website into site/public
site-build:
    {{ zola }} build

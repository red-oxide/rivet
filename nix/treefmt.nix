# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# Languages devfmt formats beyond its defaults (Nix, shell, just, TOML,
# Markdown, JSON, YAML).
_: {
  perSystem.treefmt.devfmt = {
    css.enable = true;
    html.enable = true;
  };
}

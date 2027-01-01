<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

# Changelog

All notable changes to rivet are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions use
CalVer: `YY.MINOR.PATCH`, where `YY` is the calendar year.

## [Unreleased]

### Added

- Fourteen more color schemes, from twinight's seven new themes: `twinight`,
  `scorecard`, `rain-delay`, `cactus`, `grapefruit`, `barnstorm` and
  `blue-ridge`, each with a `-light` variant. Any of them can be a site's
  `extra.rivet.theme`.
- A `schemes` component: a preview card for each color scheme, drawn in that
  scheme, for all of them or the ones named, optionally linking each to a page.
- [rivet.red-oxide.org](https://rivet.red-oxide.org), the documentation, built
  with rivet from `site/`.

### Fixed

- The Atom feed carries the full post in every entry. Zola's own template, which
  rivet's started from, sends only the summary for a post with a
  `<!-- more -->` break, so feed readers showed just the opening paragraph;
  the summary is still there as `<summary>`.

### Changed

- The color custom properties (`--background`, `--blue` and the rest) are
  declared on every `[data-theme]` element as well as `:root`, so a block
  marked with another scheme is drawn in that scheme's colors.
- base24-themes is now twinight: the palette pin is `twinight`
  (`gh:red-oxide/twinight`), and `just update twinight` refreshes it.
- The flake's inputs (nixpkgs, devfmt, base24-themes) are pinned with
  [tack](https://github.com/manic-systems/tack) in `.tack/` instead of flake
  inputs, and `flake.lock` is gone. A daily `update-pins` workflow runs
  `tack update` in place of `update-flake-lock`; the dev shell has tack, and
  `just update` / `just look` / `just tack` run it.
- devfmt only formats Nix, shell, just, TOML, Markdown, JSON and YAML unless
  told otherwise, so `nix/treefmt.nix` turns on CSS/SCSS and HTML.

## [26.0.0] - 2026-11-24

### Added

- Templates and styles extracted from chris.palmerlife.online and made
  site-agnostic: navigation, footer, hero, recent posts, logo and Open Graph
  image come from `[extra.rivet]`.
- `extra.rivet.feed_image`, written as the Atom feed's `<icon>` and `<logo>`
  through an override of Zola's `atom.xml`.
- `extra.rivet.style`, with a new `dugout` style as the default: home plate
  before the title, bases before nav links, tags and `h3`, a stitched baseball
  before `h2`, and stitching along the header, footer, cards and avatar. The
  previous look stays available as `terminal`.
- Every [base24-themes](https://github.com/red-oxide/base24-themes) scheme, dark
  and light, generated into `sass/_palette.scss`. `extra.rivet.theme` picks one
  (default `birdland`); an unknown name fails the build and lists the valid
  ones.
- `nix run .#generate-palette` to regenerate the palette, and flake checks that
  fail when the generated files are stale.
- REUSE compliance: SPDX headers, `REUSE.toml`, `LICENSES/` and a `reuse lint`
  flake check.

### Changed

- References point at the red-oxide GitHub org.
- CI uses the shared workflows in red-oxide/github-workflows.

### Fixed

- `[!IMPORTANT]` and `[!WARNING]` alerts lost their border and label color.
- Pages now declare their color scheme, so browser auto-dark modes no longer
  repaint them.
- In the `dugout` style, post titles in the blog and project lists showed the
  baseball's seams without the ball.
- Stylesheets are cache-busted, so a browser no longer keeps showing an old look
  after a deploy.

[26.0.0]: https://github.com/red-oxide/rivet/releases/tag/v26.0.0
[unreleased]: https://github.com/red-oxide/rivet/compare/v26.0.0...HEAD

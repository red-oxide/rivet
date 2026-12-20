+++
title = "Install rivet"
description = "Add the theme as a submodule and name it in zola.toml."
weight = 1
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

## Add the submodule

rivet goes in your site's `themes/` directory as a git submodule, so your site
records exactly which commit it builds with:

```sh
git submodule add https://github.com/red-oxide/rivet.git themes/rivet
```

A fresh clone of your site then needs `git submodule update --init` before it
builds. To move to rivet's latest commit later, and commit the result:

```sh
git submodule update --init --remote themes/rivet
git add themes/rivet
```

## Turn it on

Name the theme in `zola.toml` and let Zola compile its stylesheet:

```toml
theme = "rivet"
compile_sass = true
```

That is enough for `zola serve` to show your site in rivet, in the `birdland`
scheme and the `dugout` style. Everything else is optional and goes under
`[extra.rivet]`; see [Configure](@/guide/configure.md).

To render GitHub-style alerts, like the ones in the
[sample post](@/sample/box-score.md), turn them on too:

```toml
[markdown]
github_alerts = true
```

## Add your icons

rivet links three icons that your site provides in `static/`:

| File                   | Used for                              |
| ---------------------- | ------------------------------------- |
| `favicon.ico`          | browser tabs, 48×48                   |
| `favicon.svg`          | browser tabs that take SVG            |
| `apple-touch-icon.png` | iOS home screen and bookmarks, 180×180 |

The theme doesn't ship any, so a site without them gets the browser's default.

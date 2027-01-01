+++
title = "rivet"
description = "A terminal-flavored Zola theme in the twinight palettes, with a baseball style and a shell-prompt one."
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

A [Zola](https://www.getzola.org) theme with a monospace, terminal-flavored
layout, colored by the [twinight](https://twinight.red-oxide.org) schemes. It
runs [chris.palmerlife.online](https://chris.palmerlife.online),
[red-oxide.org](https://red-oxide.org),
[pressbox.red-oxide.org](https://pressbox.red-oxide.org) and this site, which is
built from the same commit of rivet that it documents.

- **Twenty-six color schemes**, a dark and a light variant of thirteen twinight
  themes, picked with one setting. An unknown name fails the build.
- **Two styles** over the same layout: **dugout**, with home plate, bases and
  baseballs, and **terminal**, with shell prompts.
- **Everything in `zola.toml`**: navigation, footer links, a hero image, recent
  posts, a logo and link-preview images, under `[extra.rivet]`.
- **Templates for a personal site**: pages, sections, dated posts with reading
  time and tags, project pages that pull in a README, and an Atom feed with the
  full post.
- **No JavaScript.** Pages are plain HTML and one stylesheet.

{{ <schemes names="birdland, harbor-light, spangled" /> }}

All twenty-six are on the [Colors](@/guide/colors.md#the-schemes) page.

## Get started

The [guide](@/guide/_index.md) adds rivet to a Zola site and walks through
[its settings](@/guide/configure.md), [color schemes](@/guide/colors.md),
[styles](@/guide/styles.md), [templates](@/guide/templates.md) and
[deploying](@/guide/deploy.md). The [reference](@/reference/_index.md) lists
every setting and template, and the [sample posts](@/sample/_index.md) show what
a blog looks like.

The source is at
[github.com/red-oxide/rivet](https://github.com/red-oxide/rivet), under the MIT
License.

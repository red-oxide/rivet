+++
title = "Colors"
description = "Pick one of the twelve twinight schemes, and use its colors in your own styles."
weight = 3
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

rivet ships every [twinight](https://twinight.red-oxide.org) scheme: six themes,
each with a dark variant and a `-light` one. A site uses one, named in
`zola.toml`:

```toml
[extra.rivet]
theme = "harbor-light"
```

The default is `birdland`, the scheme this site uses. A name rivet doesn't have
fails the build, with the list of the ones it does.

## The schemes

Each card below is drawn in its own scheme, by the same stylesheet as this page.

{{ <schemes /> }}

## Using the colors

Every color is a CSS custom property, so a site's own `site.scss` can use the
scheme it's in. The 24 Base24 slots are `--base00` to `--base17`, and rivet
names the ones it uses:

| Property                                                | Slot                | Used for                        |
| ------------------------------------------------------- | ------------------- | ------------------------------- |
| `--background`                                          | `base00`            | the page                        |
| `--background-secondary`                                | `base01`            | inline code and the footer      |
| `--background-highlight`                                | `base02`            | borders and selection           |
| `--foreground-muted`                                    | `base04`            | dates, captions and meta lines  |
| `--foreground`                                          | `base05`            | text                            |
| `--foreground-bright`, `--foreground-maximum`           | `base06`, `base07`  | headings, and the brightest text |
| `--red`, `--orange`, `--yellow`, `--green`              | `base08` to `base0B` | accents                         |
| `--cyan`, `--blue`, `--magenta`, `--gray`               | `base0C` to `base0F` | accents; `--blue` for links     |
| `--red-bright` … `--magenta-bright`                     | `base12` to `base17` | brighter accents                |

They follow the scheme of the nearest element with a `data-theme` attribute.
`<html>` carries the site's, so a block marked with another scheme is drawn in
that one:

```html
<div data-theme="spangled-light">
  <p>Drawn in Spangled Light, whatever the page is in.</p>
</div>
```

That is how the cards above work. The `schemes` component draws them, for any
site using rivet:

{% raw %}

```
{{ <schemes /> }}
{{ <schemes names={["harbor", "harbor-light"]} /> }}
{{ <schemes link="themes/" /> }}
```

{% endraw %}

With no `names` it shows every scheme rivet has, and `link` makes each card a
link to that path plus the scheme's name.

## Where the schemes come from

`sass/_palette.scss` holds a block of the 24 colors for each scheme, generated
from rivet's pin of twinight. A site gets new schemes when it moves its
submodule to a rivet commit that has them; see
[Install rivet](@/guide/install.md#add-the-submodule).

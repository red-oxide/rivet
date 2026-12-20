+++
title = "Configure"
description = "Navigation, footer, home page and link previews, all from zola.toml."
weight = 2
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

rivet reads its settings from `[extra.rivet]` in `zola.toml`, and a few from
Zola's own keys. All of them are optional; the [reference](@/reference/settings.md)
has the full list.

## Title, author and description

The header shows Zola's `title`, the footer `© <year> <author>`, and pages
without a description of their own use `description` for search engines and
link previews:

```toml
title = "rivet"
author = "Chris Palmer"
description = "A terminal-flavored Zola theme."
```

## Navigation and footer

`nav` is the row of links in the header. The link to the page you're on is
marked, and styled, as the current one. `footer_links` sit in the footer before
the feed link and "built with Zola":

```toml
[extra.rivet]
nav = [
  { name = "about", path = "about/" },
  { name = "blog", path = "blog/" },
]
footer_links = [{ name = "MIT / CC BY 4.0", path = "license/" }]
```

Paths are relative to `base_url`; an `@/` path, like
`@/blog/_index.md`, names a content file instead. The 404 page links home and to
`not_found_links`, or to `nav` when that isn't set.

## The home page

The home page is your root section, `content/_index.md`: its title as a large
heading and its content below. Two settings add to it.

`hero_image` puts a picture above the title, round by default, or square for a
logo. `src_2x` is an optional sharper one for high-density screens:

```toml
hero_image = { src = "avatar-256.webp", src_2x = "avatar-512.webp", size = 128, shape = "round" }
```

`recent` lists the latest pages of one section under the content, with a link to
the rest. This site lists its [sample posts](@/sample/_index.md) that way:

```toml
recent = { section = "sample/_index.md", count = 3, heading = "Sample posts" }
```

`count` defaults to 5 and `heading` to "Recent posts"; `empty` is the line shown
while the section has no pages yet.

## Logo and link previews

`logo` is a small image before the site title in the header, shown at 32×32. It
takes the place of the dugout style's home plate, so this site leaves it unset.

`og_image` is the picture link previews show (Open Graph and Twitter/X cards),
and `feed_image` the Atom feed's icon, a square PNG or JPEG:

```toml
logo = "logo.svg"
og_image = { path = "avatar-512.jpg", width = 512, height = 512 }
feed_image = "avatar-512.jpg"
```

## Your own styles

For rules of your own, add `sass/site.scss` to your site and turn on `site_css`.
rivet links the compiled `site.css` after its own stylesheet, so your rules win
ties. Use rivet's custom properties to stay in the scheme, like `var(--orange)`
or `var(--background-highlight)`; [Colors](@/guide/colors.md) lists them.

```toml
site_css = true
```

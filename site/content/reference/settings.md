+++
title = "Settings"
description = "Every key rivet reads from zola.toml."
weight = 1
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

## `[extra.rivet]`

All optional.

| Key               | Default      | Value                                                                                          |
| ----------------- | ------------ | ---------------------------------------------------------------------------------------------- |
| `theme`           | `"birdland"` | a color scheme; see [Colors](@/guide/colors.md)                                                |
| `style`           | `"dugout"`   | `"dugout"` or `"terminal"`; see [Styles](@/guide/styles.md)                                    |
| `nav`             | none         | header links: `[{ name, path }]`                                                               |
| `footer_links`    | none         | footer links: `[{ name, path }]`                                                               |
| `not_found_links` | `nav`        | links on the 404 page: `[{ name, path }]`                                                      |
| `hero_image`      | none         | above the home page's title: `{ src, src_2x?, size? = 128, shape? = "round" }`, or `"square"`  |
| `recent`          | none         | the home page's recent pages: `{ section, count? = 5, heading? = "Recent posts", empty? }`     |
| `logo`            | none         | an image before the site title, shown at 32×32                                                 |
| `og_image`        | none         | the link-preview image: `{ path, width, height }`                                              |
| `feed_image`      | none         | the Atom feed's `<icon>` and `<logo>`, a square PNG or JPEG                                    |
| `site_css`        | `false`      | link `site.css`, compiled from the site's `sass/site.scss`, after rivet's stylesheet          |

Paths are relative to `base_url`. In `nav`, `footer_links` and
`not_found_links`, an `@/` path names a content file instead.

## Zola's own keys

| Key                          | rivet uses it for                                     |
| ---------------------------- | ----------------------------------------------------- |
| `title`                      | the header, page titles and link previews             |
| `author`                     | the footer's copyright line                           |
| `description`                | pages and sections without their own description      |
| `default_language`           | `<html lang>`                                         |
| `compile_sass`               | must be `true`: rivet's stylesheet is Sass            |
| `generate_feeds`             | the Atom feed, and links to it in the head and footer |
| `taxonomies`                 | a `tags` taxonomy, for posts' tags                    |
| `markdown.github_alerts`     | `> [!NOTE]`-style alerts, which rivet colors          |

## Static files

rivet links `favicon.ico`, `favicon.svg` and `apple-touch-icon.png` from the
site's `static/`.

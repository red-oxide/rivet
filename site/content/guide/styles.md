+++
title = "Styles"
description = "Dugout's baseball marks, or terminal's shell prompts, over the same layout."
weight = 4
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

A style changes the marks around rivet's layout and leaves the layout, fonts and
colors alone. Pick one in `zola.toml`:

```toml
[extra.rivet]
style = "terminal"
```

## dugout

The default, and the style this site is in. Baseball marks stand in for the
prompts:

| Where                          | Mark                                  |
| ------------------------------ | ------------------------------------- |
| before the site title          | home plate (unless a `logo` is set)   |
| before nav links and tags      | a base                                |
| before `##` and `###` headings | a baseball and a base                 |
| header, footer, cards, avatar  | a line of red stitching               |
| links to a section             | its title and an arrow, like "Blog →" |
| the 404 page                   | "Foul ball."                          |

## terminal

Shell prompts, the way the theme started:

| Where                       | Mark                         |
| --------------------------- | ---------------------------- |
| before the site title       | `~/`                         |
| before nav links            | `./`                         |
| before the home page title  | `$`                          |
| before headings             | `#`, `##` and `###`          |
| before tags                 | `#`                          |
| around a post's date line   | `[…]`                        |
| links to a section          | `./blog`                     |
| the 404 page                | "No such file or directory." |

## Styling for one style

`<body>` carries `rivet-dugout` or `rivet-terminal`, so rules in your
`site.scss` can apply to one style only:

```scss
.rivet-terminal .post-title a {
  color: var(--green);
}
```

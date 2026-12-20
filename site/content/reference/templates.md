+++
title = "Templates"
description = "Every template rivet ships, and what renders with it."
weight = 2
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

| Template                              | For                                                                       |
| ------------------------------------- | ------------------------------------------------------------------------- |
| `base.html`                           | every page: head, header, footer; an empty `head` block for extra tags    |
| `index.html`                          | the home page: hero from the root section, then `recent`                  |
| `page.html`                           | plain pages                                                               |
| `section.html`                        | a section, with its pages listed                                          |
| `blog-post.html`                      | dated posts, with reading time and tags                                   |
| `project.html`                        | pages that append remote Markdown (`extra.remote_md`)                     |
| `components.html`                     | the `remote_md` and `schemes` components                                  |
| `atom.xml`                            | the feed, with the full post in every entry                               |
| `taxonomy_list.html`                  | the list of tags                                                          |
| `taxonomy_single.html`                | one tag's posts                                                           |
| `nav.html`, `footer.html`, `404.html` | built from `[extra.rivet]`                                                |
| `theme-check.html`                    | generated: fails the build on an unknown `theme`                          |

A file with the same name in the site's `templates/` replaces any of them; see
[Templates](@/guide/templates.md#overriding-a-template) in the guide.

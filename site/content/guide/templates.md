+++
title = "Templates"
description = "Which template renders what, dated posts, project pages, and overriding any of them."
weight = 5
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

Zola picks a template for each page and section, and rivet has one for each kind
of content a personal or project site needs. Name one in a page's or section's
front matter with `template`, or give a section's pages one with
`page_template`.

## Pages and sections

`page.html` renders a plain page: its title and content. `section.html` renders
a section's content, then its pages, each with its date and description when
they have one. The root section uses `index.html`, the home page described in
[Configure](@/guide/configure.md#the-home-page).

## Dated posts

Give a blog's pages `blog-post.html` from its section:

```toml
+++
title = "Blog"
sort_by = "date"
page_template = "blog-post.html"
+++
```

A post shows its date, reading time and tags under the title. Tags need a
`tags` taxonomy in `zola.toml`, and rivet's `taxonomy_list.html` and
`taxonomy_single.html` render the list of tags and each tag's posts:

```toml
taxonomies = [{ name = "tags" }]
```

With `generate_feeds = true`, the head and the footer link an Atom feed. Each
entry carries the whole post, and its summary too when the post has a
`<!-- more -->` break. `feed_image` sets the feed's icon. The
[sample posts](@/sample/_index.md) are set up this way; their feed is
[atom.xml](/atom.xml).

## Project pages

`project.html` is a page that appends Markdown fetched when the site builds,
like a project's README, after its own content, so the README stays the only
copy. List the files under `extra.remote_md`:

```toml
+++
title = "pressbox"
template = "project.html"

[extra]
remote_md = [{ url = "https://raw.githubusercontent.com/red-oxide/pressbox/master/README.md", strip_title = true, stop_at = "## Development" }]
+++
```

| Key           | Does                                                                     |
| ------------- | ------------------------------------------------------------------------ |
| `url`         | the raw Markdown file to fetch                                           |
| `strip_title` | drop the `# Title` line and anything above it, like a license header     |
| `stop_at`     | drop everything from this text on, like `"## License"`                   |
| `links`       | links to rewrite, like `{ "./docs/usage.md" = "/projects/x/usage/" }`    |
| `base`        | a prefix for the remaining `./` links, like the repository's blob URL    |

If the file can't be fetched, the page says so and links to it, and the build
goes on.

## Components

Zola 0.23 lets content call components. rivet has two, usable from Markdown and
from templates: `remote_md`, which `project.html` uses, and `schemes`, the
scheme previews on the [Colors](@/guide/colors.md#using-the-colors) page.

{% raw %}

```
{{ <remote_md url="https://raw.githubusercontent.com/red-oxide/rivet/master/CHANGELOG.md" strip_title=true /> }}
```

{% endraw %}

The [changelog](@/reference/changelog.md) on this site is that call.

## Overriding a template

A template in your site's `templates/` with the same name as one of rivet's
replaces it. To add to rivet's instead, extend it. Every page extends
`base.html`, which has an empty `head` block for extra tags:

```jinja
{% raw %}{% extends "rivet/templates/page.html" %}
{% block head %}
    <link rel="me" href="https://example.social/@you">
{% endblock head %}{% endraw %}
```

Give a new template or component file a name of its own: a site file called
`components.html` would replace rivet's and drop its components.

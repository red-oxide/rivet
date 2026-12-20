+++
title = "Deploy"
description = "Build on Cloudflare Pages or in GitHub Actions, with the submodule checked out."
weight = 6
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

A rivet site is a plain Zola site, so anything that runs `zola build` can deploy
it. The one thing to get right is the submodule: a checkout without
`themes/rivet` fails with an unknown theme.

## Cloudflare Pages

Cloudflare Pages checks out submodules by itself. Create a Pages project from
the site's repository with:

| Setting                | Value                                                    |
| ---------------------- | -------------------------------------------------------- |
| Framework preset       | Zola                                                     |
| Build command          | `zola build`                                             |
| Build output directory | `public`                                                 |
| Root directory         | the site's directory, if it isn't the repository's root  |
| `ZOLA_VERSION`         | the Zola you build with locally, 0.23 or newer           |

Pull requests get their own preview URL, which is a good place to look at a
rivet update before it goes live.

## GitHub Actions

`actions/checkout` skips submodules unless asked:

```yaml
- uses: actions/checkout@v7
  with:
    submodules: true
- run: zola build
- run: zola check --skip-external-links
```

## Keeping Zola versions in step

rivet's sites record the Zola they build with in `zola.toml`, as
`extra.zola_version`, and set Cloudflare's `ZOLA_VERSION` to it. Their CI builds
with nixpkgs' Zola and fails when the two differ, so a Zola update shows up as a
failed check rather than as a site that builds differently in production. This
site does the same; see `.github/workflows/site.yml` in the
[repository](https://github.com/red-oxide/rivet).

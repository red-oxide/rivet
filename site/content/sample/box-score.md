+++
title = "Box score: every element"
date = 2026-12-20
description = "Headings, lists, code, quotes, tables and alerts, all on one page."

[taxonomies]
tags = ["sample", "typography"]
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

This post has one of everything rivet styles, so a scheme or a style can be
checked on a single page. Text has **bold**, _italic_, `inline code` and a
[link](https://www.getzola.org).

## A second-level heading

Paragraphs keep to a reading width, whatever the window. A list:

- Leadoff hitter
- Two-hole hitter
  - pinch runner, when the game is close
- Cleanup

And a numbered one:

1. Stretch
1. Throw
1. Take infield

### A third-level heading

> The quote of the day, set off from the text around it.

A code block, with a language:

```rust
fn main() {
    let innings = 9;
    println!("{innings} innings");
}
```

| Inning | Away | Home |
| ------ | ---: | ---: |
| 1 | 0 | 2 |
| 2 | 1 | 0 |
| Final | 4 | 5 |

______________________________________________________________________

## Alerts

> [!NOTE]
> Useful information, worth knowing even when skimming.

> [!TIP]
> A better way to do something.

> [!IMPORTANT]
> Something needed to get it right.

> [!WARNING]
> Something that needs attention right away.

> [!CAUTION]
> The risk of doing something.

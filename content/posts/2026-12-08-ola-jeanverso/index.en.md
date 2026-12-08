---
title: "Hello, Jeanverso"
date: 2026-12-08T10:00:00-03:00
slug: hello-jeanverso
description: "First post: why this blog exists and how it was built with Hugo, GitHub Pages and Cloudflare."
tags: [blog, hugo, github-pages]
---

Welcome to **Jeanverso**. This is the first post.

## How the site works

- **Hugo** turns Markdown files into static HTML.
- **GitHub Actions** builds the site on every push to `main`.
- **GitHub Pages** hosts the result for free.
- **Cloudflare** handles DNS for `jeanverso.com`.

## How to publish a new post

```bash
hugo new content posts/2026-12-09-my-post/index.md
hugo server -D   # preview at http://localhost:1313
git add . && git commit -m "post: my post" && git push
```

For the Portuguese version, create `index.md` in the same folder.

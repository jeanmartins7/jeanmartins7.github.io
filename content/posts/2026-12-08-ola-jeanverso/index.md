---
title: "Olá, Jeanverso"
date: 2026-12-08T10:00:00-03:00
slug: ola-jeanverso
description: "Primeiro post do blog: por que ele existe e como foi montado com Hugo, GitHub Pages e Cloudflare."
tags: [blog, hugo, github-pages]
---

Bem-vindo ao **Jeanverso**. Este é o primeiro post.

## Como o site funciona

- **Hugo** gera HTML estático a partir de arquivos Markdown.
- **GitHub Actions** compila o site a cada push na branch `main`.
- **GitHub Pages** hospeda o resultado de graça.
- **Cloudflare** cuida do DNS de `jeanverso.com`.

## Como publicar um post novo

```bash
hugo new content posts/2026-12-09-meu-post/index.md
hugo server -D   # preview em http://localhost:1313
git add . && git commit -m "post: meu post" && git push
```

Para a versão em inglês, crie `index.en.md` na mesma pasta.

# jeanverso.com

Blog pessoal do Jean Martins. Hugo + tema [Hextra](https://github.com/imfing/hextra), bilíngue (pt-BR / en), hospedado no GitHub Pages com DNS no Cloudflare.

## Rodar localmente

Requer Hugo **extended** 0.161+ e Go.

```bash
hugo server -D          # http://localhost:1313
```

## Novo post

```bash
hugo new content posts/AAAA-MM-DD-meu-post/index.md      # português
hugo new content posts/AAAA-MM-DD-meu-post/index.en.md   # inglês (opcional)
```

Preencha `title`, `slug`, `description` e `tags`, e tire o `draft: true`.
O post sai em `/AAAA/MM/DD/slug/` (inglês em `/en/AAAA/MM/DD/slug/`).

## Deploy

Push na `main` dispara `.github/workflows/deployment.yml`, que compila e publica no GitHub Pages.

## Estrutura

- `hugo.yaml`: configuração, idiomas e menus.
- `layouts/home.html`: página inicial com os posts recentes.
- `layouts/_partials/custom/`: fontes, CSS e rodapé injetados no Hextra.
- `assets/css/jeanverso.css`: paleta "papel" e tipografia editorial.
- `i18n/`: textos da interface em pt-BR e en.

## DNS (Cloudflare)

| Tipo  | Nome | Conteúdo                | Proxy    |
|-------|------|-------------------------|----------|
| A     | @    | 185.199.108.153         | DNS only |
| A     | @    | 185.199.109.153         | DNS only |
| A     | @    | 185.199.110.153         | DNS only |
| A     | @    | 185.199.111.153         | DNS only |
| AAAA  | @    | 2606:50c0:8000::153     | DNS only |
| AAAA  | @    | 2606:50c0:8001::153     | DNS only |
| AAAA  | @    | 2606:50c0:8002::153     | DNS only |
| AAAA  | @    | 2606:50c0:8003::153     | DNS only |
| CNAME | www  | jeanmartins7.github.io  | DNS only |

Deixe "DNS only" até o GitHub emitir o certificado HTTPS. Depois, se quiser o proxy laranja, use SSL/TLS **Full (strict)** no Cloudflare.

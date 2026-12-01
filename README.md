# Personal research website

Source for <https://jessecusack.github.io>, built with [Hugo](https://gohugo.io) and the [HugoBlox Kit](https://github.com/HugoBlox/kit) theme.

## Setup

```sh
brew install hugo go node pnpm
git submodule update --init   # public/ is the GitHub Pages repository
pnpm install
```

## Preview and deploy

```sh
pnpm dev                      # local preview at http://localhost:1313 (search only works after a deploy build)
./deploy.sh "commit message"  # build into public/ and push it live
```

## Where things live

| What | File |
| --- | --- |
| Homepage sections, including interests, education, project list and contact | `content/_index.md` |
| Bio and links | `data/authors/me.yaml` |
| Photo | `assets/media/authors/me.jpg` |
| Gallery photos | `assets/media/albums/misc/` |
| Publications, project pages | `content/publication/`, `content/project/` |
| Menu, appearance | `config/_default/menus.yaml`, `config/_default/params.yaml` |

## Updating

`brew upgrade hugo go pnpm`, then `hugo mod get github.com/HugoBlox/kit/modules/blox@main && hugo mod tidy` and `pnpm update`. Check the preview before deploying; the theme often lags behind new Hugo releases.

Two workarounds exist for Hugo 0.171, and can be removed once the theme no longer needs them:

- `security.exec.allow` in `config/_default/hugo.yaml`
- `layouts/_partials/functions/resolve_gallery_items.html`

Keep `preact` on version 10 unless the theme moves to 11.

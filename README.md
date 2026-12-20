# Crawl

A roguelike played in a web browser by everyone on one server, in one shared
world that goes on whether anyone is playing or not. It is written in
[Slug](https://sluglang.org/). See
[the website](https://sluglang.github.io/crawl/).

## Play it in a container

```sh
docker run --rm -p 127.0.0.1:8080:8080 -v crawl-world:/work \
  ghcr.io/sluglang/slug \
  run https://github.com/sluglang/crawl/releases/latest/download/crawl.clutch \
  --host=0.0.0.0
```

Then open <http://127.0.0.1:8080/>. Ctrl-C saves the world and stops; the
`crawl-world` volume keeps it for the next run. This runs the newest release.

Crawl is multiplayer. To let others on your network join, publish the port
with `-p 8080:8080` instead, and give them `http://<your-address>:8080/`,
with your machine's network address, not the one Crawl prints. Anyone who can
reach the port can play, over unencrypted HTTP, so don't open it to the
internet.

## Run it with Slug

With a [Slug](https://github.com/sluglang/slug-rs/releases) 0.11.0 release on
your `PATH`:

```sh
slug .                  # run src/main.slug
slug tests/all.slug     # run the tests
slug add <name>         # depend on a clutch
```

[The guide](docs/guide.md) covers the server's options and how the game plays.

`slug-lang/` introduces the language; `slug init --sync` updates it.
`.slug/docs/` documents Slug and the dependencies; it is generated.

## Website

The source of the website is in `website/`, with the guide and decisions
mounted from `docs/`, so edit them there. Build it with
[SSG](https://github.com/sluglang/ssg) 0.4.0:

```sh
slug ssg-0.4.0.clutch serve --project website --port 8000
```

SSG fetches its `slug-docs` documentation theme from its release, as
`website/site.toml` pins.

## History

Crawl began in [slug-rs](https://github.com/sluglang/slug-rs) as the
`slug-games-crawl` clutch. Commits from that time name files under their old
paths.

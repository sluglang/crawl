# Crawl

A roguelike played in a web browser by everyone on one server, in one shared
world that goes on whether anyone is playing or not. It is written in
[Slug](https://sluglang.org/).

## Play it in a container

```sh
docker run --rm -p 127.0.0.1:8080:8080 -v crawl-world:/work \
  ghcr.io/sluglang/slug \
  run https://github.com/sluglang/crawl/releases/latest/download/crawl.clutch \
  --host=0.0.0.0
```

Then open <http://127.0.0.1:8080/>. Ctrl-C saves the world and stops; the
`crawl-world` volume keeps it for the next run. This runs the newest release.

## Run it with Slug

With a [Slug](https://github.com/sluglang/slug-rs/releases) 0.9.0 release on
your `PATH`:

```sh
slug .                  # run src/main.slug
slug tests/all.slug     # run the tests
slug add <name>         # depend on a clutch
```

[The guide](docs/guide.md) covers the server's options and how the game plays.

`slug-lang/` introduces the language; `slug init --sync` updates it.
`.slug/docs/` documents Slug and the dependencies; it is generated.

## History

Crawl began in [slug-rs](https://github.com/sluglang/slug-rs) as the
`slug-games-crawl` clutch. Commits from that time name files under their old
paths.

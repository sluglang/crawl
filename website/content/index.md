+++
title = "Crawl"
description = "A roguelike played in a web browser by everyone on one server, in one shared world."
order = 0
template = "home"
home = true
+++

# Crawl

A roguelike played in a web browser by everyone on one server, in one shared
world that goes on whether anyone is playing or not. It is written in
[Slug](https://sluglang.org/) and served over HTTP with HTMX.

## Play it in a container

With Docker, nothing else needs installing:

```sh
docker run --rm -p 127.0.0.1:8080:8080 -v crawl-world:/work \
  ghcr.io/sluglang/slug \
  run https://github.com/sluglang/crawl/releases/latest/download/crawl.clutch \
  --host=0.0.0.0
```

Then open <http://127.0.0.1:8080/>. Ctrl-C saves the world and stops, and the
`crawl-world` volume keeps it for the next run. This runs the newest release.

## Play with others

To let others on your network join, publish the port with `-p 8080:8080`
instead, and give them `http://<your-address>:8080/`, with your machine's
network address, not the one Crawl prints. Anyone who can reach the port can
play, over unencrypted HTTP, so don't open it to the internet.

## Run it with Slug

With a [Slug release](https://github.com/sluglang/slug-rs/releases):

```sh
slug run https://github.com/sluglang/crawl/releases/latest/download/crawl.clutch
```

## Learn more

- [The guide](docs/guide.md) covers the server's options and how the
  game plays.
- Why the world is built as it is:
  [a shared world](docs/decisions/2026-10-26-crawl-shared-world.md) and
  [a living world](docs/decisions/2026-11-01-crawl-living-world.md).

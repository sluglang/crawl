# Changelog

## Unreleased

- Crawl now runs on Slug 0.14.0, which it needs, with its clutches pinned to
  that release. The website is built with SSG 0.5.3, and the tests run with
  `slug test`.

## 0.2.0 (2026-12-20)

- A website, at <https://sluglang.github.io/crawl/>. It fetches the `slug-docs`
  theme from SSG's release, instead of keeping a copy, and is built with SSG
  0.4.0 on Slug 0.11.0.
- Crawl now runs on Slug 0.11.0: its clutches are pinned to the 0.11.0 release,
  and its function types, records and errors use the 0.11.0 syntax.

## 0.1.0 (2026-12-14)

- Crawl is its own project, moved from the `slug-games-crawl` clutch of
  [slug-rs](https://github.com/sluglang/slug-rs). Its modules are now `crawl`
  and `crawl.*`, and its options in `slug.toml` go under `[main]`.

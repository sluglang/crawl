# Changelog

## Unreleased

- A website, at <https://sluglang.github.io/crawl/>. It fetches the `slug-docs`
  theme from SSG's release, instead of keeping a copy, and is built with SSG
  0.3.0 on Slug 0.10.0.

## 0.1.0 (2026-12-14)

- Crawl is its own project, moved from the `slug-games-crawl` clutch of
  [slug-rs](https://github.com/sluglang/slug-rs). Its modules are now `crawl`
  and `crawl.*`, and its options in `slug.toml` go under `[main]`.

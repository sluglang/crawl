# Release Crawl

Crawl is distributed as `crawl-<version>.clutch`, a runnable Slug archive. Each
release also attaches it as `crawl.clutch`, so that
`https://github.com/sluglang/crawl/releases/latest/download/crawl.clutch`
always gives the newest. Slug 0.11.0 runs that name from an address, and runs
the downloaded file too.

## Prepare the files

Set `SLUG_HOME` to the absolute path of the Slug release directory. Confirm
the version in `project.toml`, then run:

```sh
"$SLUG_HOME/bin/slug" deps fetch
"$SLUG_HOME/bin/slug" tests/all.slug
sh scripts/prepare-release.sh
(cd dist/release && shasum -a 256 -c SHA256SUMS)
```

The script packs twice and compares the bytes, then runs the archive from a
temporary directory: it serves a page, and saves when stopped.

## Review and publish

1. Write `docs/release-notes/<version>.md`, and move the Unreleased entries of
   the changelog into a dated section.
2. Tag the reviewed commit `v<version>` and push the tag. Pack from that
   commit, and attach both archives and `SHA256SUMS` to a GitHub release draft.
3. After publishing, run the `docker run` command in the README. If the release
   needs a newer Slug, check that the image's `latest` tag has it.
4. Point the Docker pages of slug-rs (its README, `docs/reference/docker.md`
   and the website's Get started page) at the address, if they do not yet.

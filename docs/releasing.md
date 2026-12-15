# Release Crawl

Crawl is distributed as `crawl-<version>.clutch`, a runnable Slug archive. An
archive must keep that name to run.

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

1. Write `docs/release-notes/<version>.md`, move the Unreleased entries of the
   changelog into a dated section, and set the version in the download
   addresses in `README.md` and `docs/guide.md`.
2. Tag the reviewed commit `v<version>` and push the tag. Pack from that
   commit, and attach the archive and `SHA256SUMS` to a GitHub release draft.
3. After publishing, run the `docker run` command in the README.
4. Point the Docker pages of slug-rs (its README, `docs/reference/docker.md`
   and the website's Get started page) at the new address.

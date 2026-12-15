#!/bin/sh
# Packs Crawl, checks that the archive serves a page and saves when stopped,
# and writes it to dist/release/, also as crawl.clutch, whose address stays
# the same from one release to the next, with SHA256SUMS.
set -eu

repo=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
case ${SLUG_HOME:-} in
    /*) runner="$SLUG_HOME/bin/slug" ;;
    *) echo 'Set SLUG_HOME to the absolute path of the Slug release directory.' >&2; exit 1 ;;
esac
test -x "$runner" || { echo "Slug release executable is unavailable: $runner" >&2; exit 1; }

scratch=$(mktemp -d)
server=
trap 'test -z "$server" || kill "$server" 2>/dev/null || true; rm -rf "$scratch"' EXIT
mkdir "$scratch/first" "$scratch/second" "$scratch/consumer"
cd "$repo"
archive=$("$runner" pack . "$scratch/first")
repacked=$("$runner" pack . "$scratch/second")
cmp "$archive" "$repacked"

# Run it outside the checkout, on a small new world and a free port.
cd "$scratch/consumer"
"$runner" "$archive" --port=0 --size=4 --history=2 >log 2>&1 &
server=$!
url=
for _ in $(seq 60); do
    url=$(sed -n 's/^Crawl: \([^ ]*\) .*/\1/p' log)
    test -z "$url" || break
    sleep 1
done
test -n "$url" || { cat log >&2; exit 1; }
curl --fail --silent --show-error --max-time 30 "$url" >/dev/null
kill -TERM "$server"
wait "$server"
server=
grep -qx 'Saved\.' log || { cat log >&2; exit 1; }

output="$repo/dist/release"
mkdir -p "$output"
archive_name=$(basename -- "$archive")
cd "$scratch/first"
cp "$archive_name" crawl.clutch
shasum -a 256 "$archive_name" crawl.clutch > SHA256SUMS
cp "$archive_name" crawl.clutch SHA256SUMS "$output/"
printf 'Prepared %s, %s and %s\n' "$output/$archive_name" "$output/crawl.clutch" "$output/SHA256SUMS"

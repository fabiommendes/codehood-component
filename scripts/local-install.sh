#!/usr/bin/env bash
# Install this package into a private ELM_HOME so the official compiler can use
# it as `fabiommendes/codehood-component 1.0.0` without publishing it.
#
#   scripts/local-install.sh           # (re)install into tmp/elm-home
#   scripts/local-install.sh --check   # also compile fixtures/app and check
#                                      # that fixtures/forbidden/* fail to compile
#
# The compiled cache of the package (`artifacts.dat`) is deleted on every run,
# so a source change is always picked up.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
elm_home="${ELM_HOME_LOCAL:-$root/tmp/elm-home}"
real_home="${REAL_ELM_HOME:-$HOME/.elm}"
version="$(sed -n 's/.*"version": "\(.*\)".*/\1/p' "$root/elm.json")"
name="fabiommendes/codehood-component"
pkgs="$elm_home/0.19.2/packages"

mkdir -p "$pkgs"
if [ ! -d "$pkgs/elm" ]; then
    cp -r "$real_home/0.19.2/packages/elm" "$pkgs/elm"
fi
if [ ! -f "$pkgs/registry.dat" ]; then
    cp "$real_home/0.19.2/packages/registry.dat" "$pkgs/registry.dat"
fi

dest="$pkgs/$name/$version"
rm -rf "$dest"
mkdir -p "$dest"
cp "$root/elm.json" "$root/LICENSE" "$root/README.md" "$dest/"
cp -r "$root/src" "$dest/src"
python3 -I "$root/scripts/registry.py" "$pkgs/registry.dat" "$name" "$version" >/dev/null

echo "installed $name $version in $elm_home"
echo "use it with: ELM_HOME=$elm_home elm make ..."

if [ "${1:-}" = "--check" ]; then
    export ELM_HOME="$elm_home"
    rm -rf "$root/fixtures/app/elm-stuff" "$root/fixtures/forbidden/elm-stuff"

    (cd "$root/fixtures/app" && elm make src/Main.elm --output=/dev/null)
    echo "ok: fixtures/app compiles"

    status=0
    for file in "$root"/fixtures/forbidden/src/*.elm; do
        mod="$(basename "$file" .elm)"
        out="$(cd "$root/fixtures/forbidden" && elm make "src/$mod.elm" --output=/dev/null 2>&1 || true)"
        if echo "$out" | grep -q "MODULE NOT FOUND\|The following imports"; then
            echo "ok: $mod is refused"
        else
            echo "FAIL: $mod compiled or failed for another reason"
            echo "$out" | head -20
            status=1
        fi
    done
    exit $status
fi

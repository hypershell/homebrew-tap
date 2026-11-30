Homebrew Tap
============

This is a [Homebrew][homebrew] [tap][tap] for [HyperShell][hypershell].

[homebrew]: https://brew.sh/
[tap]: https://docs.brew.sh/Taps.html
[hypershell]: https://github.com/hypershell/hypershell

```
brew install hypershell/tap/hypershell          # latest stable (default)
brew install hypershell/tap/hypershell@2.8      # previous stable series
brew install hypershell/tap/hypershell@2.10     # pre-release series
```

Use the fully qualified name. Homebrew 7 refuses formulae from third-party taps
until they are trusted, and installing by full name trusts that formula. A bare
`brew install hypershell` after `brew tap hypershell/tap` fails until you run
`brew trust hypershell/tap`.

The versioned formulae are keg-only so they never shadow the default. To put one
on your `PATH`, along with its man pages and shell completions:

```
brew unlink hypershell
brew link --force hypershell@2.10
```

Every formula includes PostgreSQL support (pure-Python `psycopg` against
Homebrew's `libpq`), the `uuid7`, `cron` and `zstd` extras, man pages for `hs`,
`hsx` and `hyper-shell`, and bash and zsh completions.


Formulae
--------

| File                         | Series   | Role                         |
|------------------------------|----------|------------------------------|
| `Formula/hypershell.rb`      | 2.9.x    | default, latest stable       |
| `Formula/hypershell@2.8.rb`  | 2.8.x    | previous stable, keg-only    |
| `Formula/hypershell@2.10.rb` | 2.10.0aN | pre-release, keg-only        |

When a series is promoted (say 2.10.0 final), copy `hypershell.rb` to
`hypershell@2.9.rb` (class `HypershellAT29`, add `keg_only :versioned_formula`
and a 2.9 livecheck regex), point `hypershell.rb` at 2.10.0, and remove
`hypershell@2.10.rb`, or keep it for the next pre-release.


Release procedure (macOS, Apple silicon)
----------------------------------------

Run this after the version is on PyPI. Replace `X.Y.Z` with the version and
`FORMULA` with `hypershell`, `hypershell@2.8` or `hypershell@2.10`.

Tap this repository from your clone, so edits land in the clone:

```
brew tap hypershell/tap ~/Software/github.com/hypershell/homebrew-tap   # once
brew trust hypershell/tap                                                # once
```

1. Point the formula at the new sdist. `brew bump-formula-pr` can do this, or
   edit `url` and `sha256` by hand (the sdist URL and hash are on the PyPI
   "Download files" page).

2. Regenerate the Python resources. This replaces `poet`; the
   `pypi_packages` stanza in each formula holds the extras and exclusions.

   ```
   brew update-python-resources --ignore-main-package-cooldown hypershell/tap/FORMULA
   ```

3. Build, test, and audit.

   ```
   brew install --build-bottle hypershell/tap/FORMULA
   brew test hypershell/tap/FORMULA
   brew audit --strict hypershell/tap/FORMULA
   ```

4. Bottle against the release's download URL.

   ```
   brew bottle --json --root-url=https://github.com/hypershell/hypershell/releases/download/X.Y.Z hypershell/tap/FORMULA
   brew bottle --merge --write --no-commit ./*.bottle.json
   ```

5. Upload the bottle under the name Homebrew downloads. `brew bottle` writes
   `NAME--X.Y.Z.TAG.bottle.tar.gz` (two hyphens), but the formula fetches
   `NAME-X.Y.Z.TAG.bottle.tar.gz` (one hyphen). The JSON file records both
   names (`local_filename` and `filename`), so upload by the JSON:

   ```
   bin/upload-bottles --dry-run    # prints each local -> release/name mapping
   bin/upload-bottles              # gh release upload --clobber, per bottle
   ```

   This is the step that used to need a manual rename.

6. Commit and push.

   ```
   git add Formula && git commit -S -m "FORMULA X.Y.Z"
   git push origin main
   ```

A bottle serves the macOS release it was built on and newer ones, never older
ones. A bottle built on macOS 27 (`arm64_golden_gate`) leaves macOS 15 and 26
users building from source, which works but pulls in Rust and takes minutes.
Build on the oldest macOS you support, or let CI build one bottle per release.

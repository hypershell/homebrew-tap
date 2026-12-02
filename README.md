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

Edit and commit in your own clone of this repository. Do not work in the copy
Homebrew keeps under `$(brew --repository)/Library/Taps/hypershell/homebrew-tap`:
`brew update` stashes uncommitted changes there and resets or rebases it onto
the remote. `brew tap` always clones, even from a local path, so build and test
from a scratch tap cloned from your clone, and copy the result back.

1. In your clone, point the formula at the new sdist (`url` and `sha256`; both
   are on the PyPI "Download files" page) and commit, without pushing:

   ```
   git commit -S -am "FORMULA X.Y.Z"
   ```

2. Tap that commit under a scratch name, and trust it:

   ```
   brew tap hypershell/scratch ~/path/to/homebrew-tap
   brew trust hypershell/scratch
   ```

3. Regenerate the Python resources in the scratch tap. This replaces `poet`;
   the `pypi_packages` stanza in each formula holds the extras and exclusions.

   ```
   brew update-python-resources --ignore-main-package-cooldown hypershell/scratch/FORMULA
   ```

4. Build, test, and audit. An installed `hypershell/tap/FORMULA` has the same
   name, so uninstall it first.

   ```
   brew uninstall hypershell/tap/FORMULA
   brew install --build-bottle hypershell/scratch/FORMULA
   brew test hypershell/scratch/FORMULA
   brew audit --strict hypershell/scratch/FORMULA
   ```

5. Bottle against the release's download URL, and write the bottle block into
   the scratch formula.

   ```
   brew bottle --json --root-url=https://github.com/hypershell/hypershell/releases/download/X.Y.Z hypershell/scratch/FORMULA
   brew bottle --merge --write --no-commit ./*.bottle.json
   ```

6. Copy the formula back into your clone, amend the commit, and read the diff:
   only `url`, `sha256`, the resources that changed, and the bottle block.

   ```
   cp "$(brew --repository hypershell/scratch)/Formula/FORMULA.rb" Formula/
   git commit -S --amend --no-edit Formula/FORMULA.rb
   git show --stat HEAD
   ```

7. Upload the bottle under the name Homebrew downloads. `brew bottle` writes
   `NAME--X.Y.Z.TAG.bottle.tar.gz` (two hyphens), but the formula fetches
   `NAME-X.Y.Z.TAG.bottle.tar.gz` (one hyphen). The JSON file records both
   names (`local_filename` and `filename`), so upload by the JSON:

   ```
   bin/upload-bottles --dry-run    # prints each local -> release/name mapping
   bin/upload-bottles              # gh release upload --clobber, per bottle
   ```

8. Push your clone, so no formula points at a missing bottle:

   ```
   git push origin main
   ```

9. Drop the scratch tap, then refresh Homebrew's copy and check the bottle pours
   from GitHub:

   ```
   brew uninstall hypershell/scratch/FORMULA
   brew untap hypershell/scratch
   brew update
   brew install hypershell/tap/FORMULA
   brew test hypershell/tap/FORMULA
   ```

A bottle serves the macOS release it was built on and newer ones, never older
ones. A bottle built on macOS 27 (`arm64_golden_gate`) leaves macOS 15 and 26
users building from source, which works but pulls in Rust and takes minutes.
Build on the oldest macOS you support, or let CI build one bottle per release.

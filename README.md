# homebrew-personal

A personal [Homebrew](https://brew.sh) tap with custom and updated casks for
macOS apps that aren't available — or aren't current — in
[homebrew-cask](https://github.com/Homebrew/homebrew-cask).

## Usage

```sh
brew tap nd-net/personal
brew install --cask nd-net/personal/<cask-name>
```

Once tapped, `brew upgrade` will keep the installed casks current alongside
everything else.

## Casks

| Cask | Description |
| --- | --- |
| [`keep-it@2`](Casks/keep-it@2.rb) | [Keep It](https://reinventedsoftware.com/keepit/) — notebook, scrapbook and organiser tool. The `keep-it` cask in homebrew-cask is pinned to the 1.x line; this cask tracks the current 2.x release. Requires macOS 14 Sonoma or later and a Keep It 2 license from Reinvented Software. |

## Adding a cask

1. Drop a new file into [`Casks/`](Casks/) (or [`Formula/`](Formula/) for
   formulae).
2. Verify it locally:

   ```sh
   brew style --cask Casks/<name>.rb
   brew audit --cask --new --strict Casks/<name>.rb
   brew install --cask Casks/<name>.rb
   ```

3. Commit and push. `brew update` on any tapped machine will pick it up.

## License

[BSD 2-Clause](LICENSE) — same terms Homebrew itself uses.

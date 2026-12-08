# homebrew-pausing

Homebrew tap and releases for `pause`, which runs your coding agent (Claude
Code, or any command) and lets you step away to chat while it works.

## Install

```sh
brew install loremlabs/pausing/pause
```

Use the full name. Homebrew 7 trusts a formula installed by its full name;
after a bare `brew tap loremlabs/pausing`, `brew install pause` is refused
until you run `brew trust --formula loremlabs/pausing/pause`.

Without Homebrew, on macOS or Linux:

```sh
curl -fsSL https://raw.githubusercontent.com/LoremLabs/homebrew-pausing/main/install.sh | bash
```

Then:

```sh
pause claude
```

## Notes

- `Formula/pause.rb` and the releases here are published by pause's release
  workflow on each tagged release. Don't edit them by hand.
- The binaries are prebuilt for macOS (arm64, amd64) and Linux (arm64,
  amd64). No compiler or toolchain is needed.
- pause is MIT licensed (`LICENSE`). More at https://www.paus.ing.

# homebrew-tap

Homebrew casks for Bionis Labs apps.

## Draft

[Draft](https://github.com/bionis-labs/draft) is a very fast, very small note-taking app for macOS. It only takes notes.

```sh
brew install --cask bionis-labs/tap/draft
```

## How this repo is updated

Each app's release workflow writes its cask into `Casks/` when a version tag is pushed. Don't edit the files in `Casks/` by hand, the next release will overwrite them.

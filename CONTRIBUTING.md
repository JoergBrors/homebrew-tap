# Contributing

## Add an application

1. Publish a signed and notarized release (DMG, zip or pkg) in the application's repository.
2. Add `Casks/<token>.rb` following the [Cask Cookbook](https://docs.brew.sh/Cask-Cookbook): fixed `version`,
   real `sha256`, `depends_on` for architecture and macOS, `livecheck`.
3. Add the application to both language sections of `README.md`.
4. Open a pull request from a branch; the *Validate* workflow must pass.

Command-line tools go to `Formula/<name>.rb` with a `test do` block.

Release automation: an application repository can generate, test and push its cask automatically (or open a pull
request); see the scripts in [mac-snip](https://github.com/JoergBrors/mac-snip/tree/main/Scripts/release).

## Validate locally

```bash
brew tap joergbrors/tap
brew trust --tap joergbrors/tap
Scripts/validate-cask.sh joergbrors/tap Casks/<token>.rb
```

`--install` additionally installs and removes the package; use it on a disposable machine.

## Rules

No `preflight`/`postflight` scripts, no destructive `uninstall` or `zap` steps, no workarounds that remove the
quarantine attribute or weaken Gatekeeper.

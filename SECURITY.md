# Security

- Casks point to versioned release files and pin their SHA-256.
- Applications are expected to be signed with an Apple Developer ID and notarized; the validation workflow checks
  the installed application with `codesign` and `spctl` for trusted changes.
- This repository holds no signing credentials. Its workflow needs no configured secrets; it uses the read-only
  job token only for trusted changes and does not install packages from pull requests of forks.
- Applications with release automation push their generated cask directly to `main`, after style, audit, download
  and installation tests in their release pipeline; the *Validate* workflow checks the push again. Other changes
  arrive as pull requests.

Homebrew asks you to trust third-party taps: a tap's Ruby code runs on your Mac. Read a cask before installing it.

## Reporting

Please report vulnerabilities privately through
[GitHub security advisories](https://github.com/JoergBrors/homebrew-tap/security/advisories/new), not in public
issues. If private reporting is not offered, open an issue that only asks for a private contact, without details.

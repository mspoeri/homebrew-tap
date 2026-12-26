# Homebrew tap of mspoeri

| Formula | Program |
| --- | --- |
| `ff3` | Command-line client for Firefly III, from the private repository `mspoeri/fireflyiii-cli` |

The releases of `ff3` are private. You can only install it if you have access to that repository:

```sh
HOMEBREW_GITHUB_API_TOKEN=$(gh auth token) brew install mspoeri/tap/ff3
```

After every release a GitHub App opens a pull request with the new version. It is merged automatically, but only if
[these checks](.github/workflows/verify.yaml) pass: it changes nothing but the version, asset IDs and checksums, the
release is immutable and attested by GitHub, a build from the source gives the same files, and Homebrew can install it.

Report problems with a formula, also security problems, as a
[private vulnerability report](https://github.com/mspoeri/homebrew-tap/security/advisories/new).

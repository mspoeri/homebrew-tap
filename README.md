# Homebrew tap of mspoeri

| Formula | Program |
| --- | --- |
| `ff3` | [Command-line client for Firefly III](https://github.com/mspoeri/fireflyiii-cli) |

```sh
brew install mspoeri/tap/ff3
```

No token is needed. `ff3` is licensed under AGPL-3.0-only; versions up to 0.4.8 were under the MIT license. The
[license](LICENSE) in this repository applies to the tap itself.

After every release a GitHub App opens a pull request with the new version. It is merged automatically, but only if
[these checks](.github/workflows/verify.yaml) pass: it changes nothing but the version, asset IDs and checksums, the
release is immutable and attested by GitHub, a build from the source gives the same files, and Homebrew can install it.

Report problems with a formula, also security problems, as a
[private vulnerability report](https://github.com/mspoeri/homebrew-tap/security/advisories/new).

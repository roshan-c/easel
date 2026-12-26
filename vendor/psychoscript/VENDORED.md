# Vendored PsychoScript

This is `blood/psychoscript` from [anomalyco/psychoscript](https://github.com/anomalyco/psychoscript) at commit `bca03a8c46e9bd1bd741f105be14d3f07ee90fe3`. It is copied here because Blood cannot fetch it as a Git dependency: it needs a workspace file at the root of its repository.

Changes from upstream:

- `package.blood` gets `regex` with `source: .Blood`, instead of from the workspace.
- The `*_tests.blood` files, `deps.sh` and the `host` and `ffi` packages are left out.

To update, copy the folder again from a newer commit, make the same changes, and run `blood pkg lock`, `blood check` and `blood test` from the root of Easel.

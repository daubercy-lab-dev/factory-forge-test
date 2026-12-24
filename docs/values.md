# value.txt

`value.txt` holds a single value that the CI workflow checks. The expected value is `ok`.

Change it through a pull request (see [CONTRIBUTING.md](../CONTRIBUTING.md)). It needs one approving review, given after the last push, with every review thread resolved. No code owner is required.

The `test` job in `.github/workflows/ci.yml` checks the file:

- It runs on every pull request and in the merge queue.
- It passes when at least one whole line of the file is exactly `ok`; `okay` or `not ok` do not match.
- Otherwise the `test` check turns red with `value.txt is not ok`.

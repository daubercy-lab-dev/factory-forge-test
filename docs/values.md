# value.txt

`value.txt` holds a single value that the CI workflow checks. The expected value is `ok`.

Change it like any other file: open a pull request (see [CONTRIBUTING.md](../CONTRIBUTING.md)).

The `test` job in `.github/workflows/ci.yml` checks the file:

- It runs on every pull request and in the merge queue.
- It passes when at least one line of the file is exactly `ok`.
- Otherwise it fails with `value.txt is not ok`.

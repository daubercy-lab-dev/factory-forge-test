# factory-forge-test
Throwaway repository to test a forge integration

## Checks

Run the same check as the `test` workflow from the repository root:

```sh
grep -qx ok value.txt || echo "value.txt is not ok"
```

The `test` workflow runs on pull requests and in the merge queue, not on a push to main.

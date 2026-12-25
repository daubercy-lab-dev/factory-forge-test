# The checks of this repository. GITHUB_EVENT_NAME is set by GitHub Actions.
echo "checking value"
sleep 25
grep -qx ok value.txt || { echo "value.txt is not ok"; exit 1; }
if [ "$GITHUB_EVENT_NAME" = merge_group ] && [ -e only-alone.txt ]; then echo "only-alone.txt may not go through the merge queue"; exit 1; fi
if [ "$GITHUB_EVENT_NAME" = push ] && [ -e not-on-main.txt ]; then echo "not-on-main.txt may not be on main"; exit 1; fi
exit 0

# Run by .github/workflows/tests.yml on every pull request to main, as `sh ci/run-tests.sh`.
# It fails on purpose until the project declares how its tests run: a check that
# cannot fail is not a check. In the project's first work item, replace the last
# two lines with the project's test command (for example `go test ./...`) and
# keep `set -eu`, so a failing command fails the step. This file is an ordinary
# one: it changes through a normal pull request.
set -eu
echo "no test command declared: replace ci/run-tests.sh in the project's first work item" >&2
exit 1

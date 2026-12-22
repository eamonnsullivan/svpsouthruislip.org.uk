#!/bin/sh
# Run the same checks as .github/workflows/pull-request.yml.
set -eu
cd "$(dirname "$0")/.."

hugo --gc --minify --cleanDestinationDir --panicOnWarning --printPathWarnings
python3 -m unittest discover -s tests -v

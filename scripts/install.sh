#!/usr/bin/env sh
set -eu

PACKAGE_NAME="${ACTOR_NPM_PACKAGE:-@useactor/cli}"

need() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Actor install requires $1." >&2
    exit 1
  fi
}

need node
need npm

NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]')"
if [ "$NODE_MAJOR" -lt 22 ]; then
  echo "Actor requires Node.js 22.14 or newer. Found $(node --version)." >&2
  exit 1
fi

echo "Installing Actor CLI from npm package ${PACKAGE_NAME}..."
npm install --global "$PACKAGE_NAME"

echo "Verifying actor..."
actor --help >/dev/null

echo "Actor CLI installed. Run: actor"

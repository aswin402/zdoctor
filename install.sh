#!/usr/bin/env sh
set -eu

INSTALL_DIR="${ZDOCTOR_INSTALL_DIR:-$HOME/.local/bin}"
REPO_URL="https://github.com/aswin402/zdoctor.git"

if ! command -v blood >/dev/null 2>&1; then
  echo "error: Blood compiler not found on PATH." >&2
  echo "Install Blood from https://github.com/anomalyco/blood/releases first." >&2
  exit 1
fi

mkdir -p "$INSTALL_DIR"

if [ -f "package.blood" ] && grep -q 'name: "zdoctor"' package.blood 2>/dev/null; then
  echo "Building zdoctor from current checkout..."
  blood build zdoctor.main -o "$INSTALL_DIR/zdoctor"
else
  TMP_DIR=$(mktemp -d)
  trap 'rm -rf "$TMP_DIR"' EXIT
  echo "Cloning $REPO_URL..."
  git clone --depth 1 "$REPO_URL" "$TMP_DIR/zdoctor"
  cd "$TMP_DIR/zdoctor"
  echo "Building native zdoctor binary..."
  blood build zdoctor.main -o "$INSTALL_DIR/zdoctor"
fi

chmod +x "$INSTALL_DIR/zdoctor"
echo "Installed zdoctor $("$INSTALL_DIR/zdoctor" --version) to $INSTALL_DIR/zdoctor"
case ":${PATH}:" in
  *":${INSTALL_DIR}:"*) ;;
  *) echo "Add to your PATH: export PATH=\"$INSTALL_DIR:\$PATH\"" ;;
esac

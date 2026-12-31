#!/usr/bin/env sh
set -eu

INSTALL_DIR="${ZDOCTOR_INSTALL_DIR:-$HOME/.local/bin}"
REPO="aswin402/zdoctor"
REPO_URL="https://github.com/${REPO}.git"
VERSION="${ZDOCTOR_VERSION:-latest}"

mkdir -p "$INSTALL_DIR"

detect_target() {
  os=$(uname -s)
  arch=$(uname -m)
  case "$os:$arch" in
    Linux:x86_64) echo "linux-x86_64" ;;
    Linux:aarch64|Linux:arm64) echo "linux-arm64" ;;
    Darwin:arm64) echo "macos-arm64" ;;
    *) echo "" ;;
  esac
}

verify_sha256() {
  checksum_file="$1"
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum -c "$checksum_file"
  elif command -v shasum >/dev/null 2>&1; then
    shasum -a 256 -c "$checksum_file"
  else
    echo "warning: sha256sum/shasum not found; skipping checksum verification" >&2
    return 0
  fi
}

try_prebuilt() {
  target=$(detect_target)
  [ -n "$target" ] || return 1
  command -v curl >/dev/null 2>&1 || return 1

  asset="zdoctor-${target}"
  if [ "$VERSION" = "latest" ]; then
    base="https://github.com/${REPO}/releases/latest/download"
  else
    base="https://github.com/${REPO}/releases/download/${VERSION}"
  fi

  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  echo "Downloading prebuilt ${asset} (${VERSION})..."
  curl -fsSL "${base}/${asset}" -o "${tmp}/${asset}" || return 1
  if curl -fsSL "${base}/SHA256SUMS.txt" -o "${tmp}/SHA256SUMS.txt" 2>/dev/null; then
    (
      cd "$tmp"
      grep "  ${asset}\$" SHA256SUMS.txt > one.sha256 && verify_sha256 one.sha256
    ) || return 1
  fi

  mv "${tmp}/${asset}" "${INSTALL_DIR}/zdoctor"
  chmod +x "${INSTALL_DIR}/zdoctor"
  trap - EXIT
  rm -rf "$tmp"
  return 0
}

build_from_source() {
  if ! command -v blood >/dev/null 2>&1; then
    echo "error: no prebuilt binary available for this host and Blood compiler is not installed." >&2
    echo "Install Blood from https://github.com/anomalyco/blood/releases and re-run." >&2
    exit 1
  fi

  if [ -f "package.blood" ] && grep -q 'name: "zdoctor"' package.blood 2>/dev/null; then
    echo "Building zdoctor from current checkout..."
    BLOOD_CPU="${BLOOD_CPU:-generic}" blood build zdoctor.main -o "${INSTALL_DIR}/zdoctor"
  else
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' EXIT
    echo "Cloning ${REPO_URL}..."
    git clone --depth 1 "$REPO_URL" "${tmp}/zdoctor"
    (
      cd "${tmp}/zdoctor"
      echo "Building native zdoctor binary from source..."
      BLOOD_CPU="${BLOOD_CPU:-generic}" blood build zdoctor.main -o "${INSTALL_DIR}/zdoctor"
    )
    trap - EXIT
    rm -rf "$tmp"
  fi
  chmod +x "${INSTALL_DIR}/zdoctor"
}

if [ "${ZDOCTOR_FROM_SOURCE:-0}" != "1" ] && try_prebuilt; then
  echo "Installed prebuilt zdoctor $("$INSTALL_DIR/zdoctor" --version) to ${INSTALL_DIR}/zdoctor"
else
  build_from_source
  echo "Installed zdoctor $("$INSTALL_DIR/zdoctor" --version) to ${INSTALL_DIR}/zdoctor"
fi

case ":${PATH}:" in
  *":${INSTALL_DIR}:"*) ;;
  *) echo "Add to your PATH: export PATH=\"${INSTALL_DIR}:\$PATH\"" ;;
esac

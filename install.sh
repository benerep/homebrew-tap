#!/usr/bin/env sh
set -eu

REPO="benerep/homebrew-tap"
ARCH="$(uname -m)"
case "$ARCH" in
  x86_64|amd64) DEB_ARCH="amd64"; APPIMAGE_ARCH="x86_64" ;;
  aarch64|arm64) DEB_ARCH="arm64"; APPIMAGE_ARCH="arm64" ;;
  *) echo "Unsupported architecture: $ARCH" >&2; exit 1 ;;
esac

RELEASE_JSON="$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest")"
TAG="$(printf '%s' "$RELEASE_JSON" | grep -m1 '"tag_name"' | sed -E 's/.*"tag_name": *"([^"]+)".*/\1/')"
VERSION="${TAG#v}"

if [ -z "$VERSION" ]; then
  echo "Could not determine latest BeneRep release version." >&2
  exit 1
fi

if command -v apt-get >/dev/null 2>&1 && command -v dpkg >/dev/null 2>&1; then
  TMP_DEB="$(mktemp --suffix=.deb)"
  URL="https://github.com/$REPO/releases/download/$TAG/BeneRep-$VERSION-linux-$DEB_ARCH.deb"
  echo "Downloading $URL..."
  curl -fL "$URL" -o "$TMP_DEB"
  sudo apt-get install -y "$TMP_DEB"
  rm -f "$TMP_DEB"
  echo "BeneRep $VERSION installed."
  exit 0
fi

INSTALL_DIR="${HOME}/.local/bin"
mkdir -p "$INSTALL_DIR"
APPIMAGE_PATH="$INSTALL_DIR/BeneRep.AppImage"
URL="https://github.com/$REPO/releases/download/$TAG/BeneRep-$VERSION-linux-$APPIMAGE_ARCH.AppImage"
echo "Downloading $URL..."
curl -fL "$URL" -o "$APPIMAGE_PATH"
chmod +x "$APPIMAGE_PATH"
echo "BeneRep $VERSION installed to $APPIMAGE_PATH"

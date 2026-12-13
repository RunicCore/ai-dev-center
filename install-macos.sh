#!/bin/sh
# Quarantine-free macOS Apple Silicon installer for AI Dev Center (P-24 / T-131).
# Downloads latest.json + latest.json.sig over HTTPS TLS 1.2+, verifies the Ed25519 manifest
# signature against the compiled-in RunicCore release public key, verifies the .zip SHA-256,
# extracts AI Dev Center.app with ditto, verifies codesign --deep --strict, and installs
# atomically into /Applications/AI Dev Center.app (or $HOME/Applications/AI Dev Center.app).
set -eu

fail() {
  echo "install-macos.sh: $1" >&2
  exit 1
}

[ "$(uname -s) $(uname -m)" = "Darwin arm64" ] || fail "AI Dev Center runs on macOS Apple Silicon (Darwin arm64), not $(uname -s) $(uname -m)"

FEED_URL="${DEVCENTER_FEED_URL:-https://github.com/RunicCore/ai-dev-center/releases/latest/download/latest.json}"
case "$FEED_URL" in
  https://*) ;;
  *) fail "DEVCENTER_FEED_URL must use https:// (got $FEED_URL)" ;;
esac

SIG_URL="${FEED_URL}.sig"

WORK="$(mktemp -d "${TMPDIR:-/tmp}/devcenter-macos-install.XXXXXX")"
SAME_FS_STAGE=""
cleanup() {
  rm -rf "$WORK"
  if [ -n "$SAME_FS_STAGE" ] && [ -d "$SAME_FS_STAGE" ]; then
    rm -rf "$SAME_FS_STAGE"
  fi
}
trap cleanup EXIT INT TERM

MANIFEST="$WORK/latest.json"
SIG_B64="$WORK/latest.json.sig"
SIG_BIN="$WORK/latest.json.sig.bin"
PUB_PEM="$WORK/release-public.pem"
ARCHIVE="$WORK/ai-dev-center-darwin-arm64.zip"
EXTRACT_DIR="$WORK/extracted"

cat > "$PUB_PEM" <<'EOF'
-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEAvIFIcDtLUoqhF+TtjImZDNX1YnfQ4gVSd+bqgPulUJs=
-----END PUBLIC KEY-----
EOF

fetch_https() {
  case "$1" in
    https://*) ;;
    *) fail "refusing non-HTTPS URL: $1" ;;
  esac
  curl -q --fail --silent --show-error --location \
    --proto '=https' --proto-redir '=https' --tlsv1.2 \
    --max-time 600 --max-filesize 536870912 \
    --output "$2" "$1" || fail "cannot download $1"
}

find_openssl3() {
  for cand in \
    "$(command -v openssl 2>/dev/null || true)" \
    /opt/homebrew/bin/openssl \
    /opt/homebrew/opt/openssl@3/bin/openssl \
    /usr/local/opt/openssl@3/bin/openssl \
    /usr/local/bin/openssl
  do
    if [ -n "$cand" ] && [ -x "$cand" ]; then
      if "$cand" version 2>/dev/null | grep -q '^OpenSSL '; then
        printf '%s\n' "$cand"
        return 0
      fi
    fi
  done
  return 1
}

verify_ed25519() {
  tr -d '\r\n ' < "$SIG_B64" | /usr/bin/base64 -d > "$SIG_BIN" 2>/dev/null || fail "failed to decode base64 signature from $SIG_URL"
  sig_size="$(wc -c < "$SIG_BIN" | tr -d ' ')"
  [ "$sig_size" = "64" ] || fail "invalid Ed25519 signature size ($sig_size bytes; expected 64)"

  if OPENSSL_BIN="$(find_openssl3)"; then
    "$OPENSSL_BIN" pkeyutl -verify -pubin -inkey "$PUB_PEM" -rawin -in "$MANIFEST" -sigfile "$SIG_BIN" >/dev/null 2>&1 \
      || fail "Ed25519 signature verification failed for $FEED_URL; nothing was installed"
    return 0
  fi

  if command -v node >/dev/null 2>&1; then
    node -e '
      const { verify } = require("node:crypto");
      const { readFileSync } = require("node:fs");
      const ok = verify(
        null,
        readFileSync(process.argv[1]),
        readFileSync(process.argv[2], "utf8"),
        readFileSync(process.argv[3]),
      );
      process.exit(ok ? 0 : 1);
    ' "$MANIFEST" "$PUB_PEM" "$SIG_BIN" >/dev/null 2>&1 \
      || fail "Ed25519 signature verification failed for $FEED_URL; nothing was installed"
    return 0
  fi

  fail "Ed25519 signature verification requires OpenSSL 3 (brew install openssl@3) or Node.js; macOS LibreSSL cannot verify Ed25519 raw signatures"
}

echo "Downloading release manifest..."
fetch_https "$FEED_URL" "$MANIFEST"
fetch_https "$SIG_URL" "$SIG_B64"

echo "Verifying Ed25519 manifest signature..."
verify_ed25519

ARTIFACT_URL="$(/usr/bin/plutil -extract artifacts.darwin-arm64.url raw -o - "$MANIFEST" 2>/dev/null)" \
  || fail "manifest is missing artifacts.darwin-arm64.url"
EXPECTED_SHA="$(/usr/bin/plutil -extract artifacts.darwin-arm64.sha256 raw -o - "$MANIFEST" 2>/dev/null | tr '[:upper:]' '[:lower:]')" \
  || fail "manifest is missing artifacts.darwin-arm64.sha256"

case "$ARTIFACT_URL" in
  https://*) ;;
  *) fail "artifact URL must use https:// (got $ARTIFACT_URL)" ;;
esac
printf '%s' "$EXPECTED_SHA" | grep -Eq '^[0-9a-f]{64}$' || fail "manifest SHA-256 is not 64 hex digits"

echo "Downloading AI Dev Center..."
fetch_https "$ARTIFACT_URL" "$ARCHIVE"

ACTUAL_SHA="$(/usr/bin/shasum -a 256 "$ARCHIVE" | cut -d ' ' -f 1 | tr '[:upper:]' '[:lower:]')"
[ "$ACTUAL_SHA" = "$EXPECTED_SHA" ] || fail "SHA-256 mismatch (expected $EXPECTED_SHA, got $ACTUAL_SHA); nothing was installed"

mkdir -p "$EXTRACT_DIR"
/usr/bin/ditto -xk "$ARCHIVE" "$EXTRACT_DIR" || fail "failed to extract $ARCHIVE"

STAGED_APP="$EXTRACT_DIR/AI Dev Center.app"
[ -d "$STAGED_APP" ] || fail "archive did not contain AI Dev Center.app"

echo "Verifying app bundle signature..."
/usr/bin/codesign --verify --deep --strict "$STAGED_APP" || fail "codesign verification failed; nothing was installed"

if [ -d "/Applications" ] && [ -w "/Applications" ]; then
  INSTALL_PARENT="/Applications"
else
  INSTALL_PARENT="$HOME/Applications"
  mkdir -p "$INSTALL_PARENT"
fi

TARGET_APP="$INSTALL_PARENT/AI Dev Center.app"
SAME_FS_STAGE="$(mktemp -d "$INSTALL_PARENT/.devcenter-install-stage.XXXXXX")"
STAGE_APP="$SAME_FS_STAGE/AI Dev Center.app"
BACKUP_APP="$INSTALL_PARENT/.devcenter-install-backup.$$"

/usr/bin/ditto "$STAGED_APP" "$STAGE_APP" || fail "failed to stage AI Dev Center.app into $INSTALL_PARENT"

rm -rf "$BACKUP_APP"
if [ -e "$TARGET_APP" ]; then
  mv "$TARGET_APP" "$BACKUP_APP" || fail "failed to back up existing $TARGET_APP"
fi

if ! mv "$STAGE_APP" "$TARGET_APP"; then
  if [ -e "$BACKUP_APP" ]; then
    mv "$BACKUP_APP" "$TARGET_APP" || true
  fi
  fail "failed to move staged app into $TARGET_APP"
fi

rm -rf "$BACKUP_APP"
rm -rf "$SAME_FS_STAGE"
SAME_FS_STAGE=""

/usr/bin/xattr -dr com.apple.quarantine "$TARGET_APP" 2>/dev/null || true

echo "Installed AI Dev Center to: $TARGET_APP"
echo "Launch with:"
echo "  open \"$TARGET_APP\""

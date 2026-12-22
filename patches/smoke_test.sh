#!/bin/bash
# tokei smoke test: --version + count a fixed source tree
TOKEI="$1"
[ -x "$TOKEI" ] || { echo "SMOKE_TOTAL=1 FAIL (binary missing)"; exit 1; }
export LIBPATH="${ZOSLIB_HOME:-/home/haritha/zopen_23may/zopen/usr/local/zopen/zoslib/zoslib-v4.0.5.20260618_120743.zos/lib}:${LIBPATH}"
"$TOKEI" --version > /dev/null 2>&1 || { echo "SMOKE_TOTAL=1 FAIL (--version non-zero)"; exit 1; }
TMP=$(mktemp -d /tmp/tokei_smoke.XXXXXX)
cat > "$TMP/a.rs" <<'REOF'
fn main() {
    println!("hello");
}
REOF
chtag -tc ISO8859-1 "$TMP/a.rs" 2>/dev/null
OUT=$("$TOKEI" "$TMP" 2>/dev/null)
rm -rf "$TMP"
case "$OUT" in
  *Rust*) echo "SMOKE_TOTAL=1 ok"; exit 0;;
  *) echo "SMOKE_TOTAL=1 FAIL (no Rust stats: '$OUT')"; exit 1;;
esac

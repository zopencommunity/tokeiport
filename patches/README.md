# tokeiport patches

## zos.patch (Cargo.toml only)
1. `[profile.release] lto = false` (final link is the z/OS binder)
2. `[patch.crates-io]` overlay section:
   libc-zos, encoding_rs, term_size (0.3.2 z/OS ioctl port),
   terminal_size (clap), pest/pest_meta/ignore/memmap2 (let_chains
   gates + madvise cast fix)

## New z/OS overlays (on LoP, ~/rust_overlays/)
- **term-size-zos** (term_size 0.3.2) — libc ioctl(TIOCGWINSZ)
- **pest-zos, pest-meta-zos, ignore-zos** — let_chains feature gates
- **memmap2-zos** (0.9.12) — madvise pointer cast for libc-zos

## Link shims
- **mlock_shims.c** — z/OS LE has no mlock/munlock; no-op stubs
  (advisory memory locking only, used by grep-searcher)

## smoke_test.sh (not a patch)
Counts a fixed .rs file; expects a "Rust" row in the stats table.

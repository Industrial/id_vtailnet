//! Compile `src/*.vlt` into `OUT_DIR` with Voltaic as a library, so the Nix
//! build needs no `voltaic` binary. `voltaic_driver::build::compile_dirs` prints the
//! rerun directives and, on a Voltaic error, the diagnostics, then fails the build; it
//! also writes `OUT_DIR/voltaic.rs`, the `voltaic!` macro src/lib.rs includes.

fn main() {
    voltaic_driver::build::compile_dirs(&[("src", "")]);
}

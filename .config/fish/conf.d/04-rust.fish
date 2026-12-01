# Rust toolchain (rustup installed via homebrew)

# rustup manages toolchains under ~/.rustup and puts its shims in ~/.cargo/bin.
# Prepended so the shims win over any system-installed rustc.
set -gx CARGO_HOME $HOME/.cargo
set -gx RUSTUP_HOME $HOME/.rustup

fish_add_path -g $CARGO_HOME/bin

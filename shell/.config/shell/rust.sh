# Local executables
export PATH="$HOME/.local/bin:$PATH"

# Detect Fedora (42 machines)
if [ -f /etc/os-release ] && grep -q '^ID=fedora$' /etc/os-release; then

    # Store Rust and Cargo outside the home directory
    export CARGO_HOME="/tmp/$USER/cargo"
    export RUSTUP_HOME="/tmp/$USER/rustup"
    export PATH="$CARGO_HOME/bin:$PATH"

    # Automatically install Rust if missing or unusable
    if ! "$CARGO_HOME/bin/cargo" --version >/dev/null 2>&1; then
        echo "[Rust] Installing temporary toolchain..."

        (
            umask 077
            mkdir -p "$CARGO_HOME" "$RUSTUP_HOME" &&
                curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs |
                RUSTUP_INIT_SKIP_PATH_CHECK=yes sh -s -- \
                    -y \
                    --profile minimal \
                    --no-modify-path
        )
    fi

    # Automatically install nasfmt if missing
    if command -v cargo >/dev/null 2>&1 &&
        ! command -v nasfmt >/dev/null 2>&1; then
        echo "[Rust] Installing nasfmt..."

        cargo install nasfmt --root "$HOME/.local"
    fi

else
    # Standard Rust installation on other distributions
    if [ -f "$HOME/.cargo/env" ]; then
        . "$HOME/.cargo/env"
    fi
fi

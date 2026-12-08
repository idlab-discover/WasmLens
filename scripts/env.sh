# Source this file in Bash or Zsh: source scripts/env.sh
if [ -n "${BASH_VERSION:-}" ]; then
    wasmlens_env_path="${BASH_SOURCE[0]}"
elif [ -n "${ZSH_VERSION:-}" ]; then
    eval 'wasmlens_env_path="${(%):-%x}"'
else
    printf '%s\n' 'Please source scripts/env.sh using Bash or Zsh.' >&2
    return 1
fi
WASMLENS_ROOT="$(cd "$(dirname "$wasmlens_env_path")/.." && pwd)"
export WASMLENS_ROOT
export PATH="$WASMLENS_ROOT/.tools/bin:$WASMLENS_ROOT/target/release:$WASMLENS_ROOT/deps/wasmCloud/target/release:$PATH"
export WKG_CONFIG_FILE="$WASMLENS_ROOT/wkg-registries.toml"
# Keep the large Wasmtime build manageable on development laptops.
export CARGO_BUILD_JOBS="${CARGO_BUILD_JOBS:-2}"
unset wasmlens_env_path

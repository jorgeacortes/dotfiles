#!/bin/bash

# Script to test the prompt configuration locally
# This script sources the bash_config file and launches an interactive shell
# so you can see and test the prompt

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
BASH_CONFIG="$REPO_ROOT/bash_config"

echo "=========================================="
echo "  Prompt Test Script"
echo "=========================================="
echo ""
echo "This script will:"
echo "  1. Source the bash_config file"
echo "  2. Launch an interactive bash shell"
echo "  3. Show the prompt with the new arrow"
echo ""
echo "To exit the test shell, type 'exit' or press Ctrl+D"
echo ""
echo "Current terminal: ${TERM_PROGRAM:-unknown}"
echo "Icon support: $(if [[ -n "$TERM_PROGRAM" ]] && grep -q "$TERM_PROGRAM" <<< "ghostty"; then echo "enabled"; else echo "disabled"; fi)"
echo ""
echo "=========================================="
echo ""

# Check if bash_config exists
if [[ ! -f "$BASH_CONFIG" ]]; then
    echo "ERROR: bash_config not found at $BASH_CONFIG"
    exit 1
fi

# Launch interactive bash shell with the config sourced
echo "Launching interactive bash shell with prompt configuration..."
echo ""
bash --rcfile <(cat <<EOF
# Source the bash_config
source "$BASH_CONFIG"
EOF
) -i


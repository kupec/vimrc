#!/bin/bash
set -e

# {init = ...} disables plenary's minimal mode: child nvim processes load the full
# config, specs like navigation/utils_spec require telescope via mappings
TEST_OPTS="{init = vim.fn.stdpath('config') .. '/init.lua'}"

COMMAND="PlenaryBustedDirectory lua/ $TEST_OPTS"
if [[ -n "$1" ]]; then
    COMMAND="PlenaryBustedDirectory $1 $TEST_OPTS"
fi;

nvim --headless -c "$COMMAND" && echo "Tests - OK" || { echo "Tests - FAILED"; exit 1; }

# check formatting
nvim -u NONE --headless -c 'lua require"utils.formatter".check_and_exit()'

#!/usr/bin/env bash

SEARCH_PATH="${1:-$(pwd)}"
SELECTED_DIR=$(find "$SEARCH_PATH" -mindepth 1 -maxdepth 1 -type d | fzf)

if [[ -z "$SELECTED_DIR" ]]; then
    exit 0
fi

SESSION_NAME=$(basename "$SELECTED_DIR" | tr . _)

# Look up an existing session by label
SESSION_ID=$(rex ls --json \
    | jq -r --arg n "$SESSION_NAME" '.sessions[] | select(.label == $n) | .session_id' \
    | head -n1)

# Create it if it doesn't exist
if [[ -z "$SESSION_ID" ]]; then
    SESSION_ID=$(rex new "$SESSION_NAME" --cwd "$SELECTED_DIR" --json | jq -r '.session_id')
fi

# Switch the app to it (the equivalent of tmux switch-client)
rex ${REX_CLIENT:+-C "$REX_CLIENT"} do session.select session_id="$SESSION_ID"

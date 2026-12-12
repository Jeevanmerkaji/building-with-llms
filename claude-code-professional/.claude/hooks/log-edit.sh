#!/bin/bash
input=$(cat)
tool_name=$(echo "$input" | grep -o '"tool_name"[[:space:]]*:[[:space:]]*"[^"]*"' | sed 's/.*:[[:space:]]*"\(.*\)"/\1/')

log_file="$CLAUDE_PROJECT_DIR/01-claude-code/02-intermediate/04-hooks/exercise/edit-log.txt"
echo "$(date) - $tool_name" >> "$log_file"

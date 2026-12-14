#!/bin/sh
# Names a Claude session started in this repo inside Herdr: agent name
# "how-i-work" (for `herdr agent` commands) and display name "How I Work".
# Run by the SessionStart hook in .claude/settings.json. Does nothing outside Herdr.
[ "${HERDR_ENV:-}" = 1 ] || exit 0

# Run in the background so the session starts at once. Herdr may not have
# detected the agent yet, so retry the rename for a few seconds. It also fails
# if another live agent already has the name; then only the display name is set.
(
  i=0
  while [ "$i" -lt 10 ]; do
    herdr agent rename "$HERDR_PANE_ID" how-i-work && break
    i=$((i + 1))
    sleep 1
  done
  herdr pane report-metadata "$HERDR_PANE_ID" --source dotfiles-label \
    --agent claude --display-agent "How I Work"
) </dev/null >/dev/null 2>&1 &
exit 0

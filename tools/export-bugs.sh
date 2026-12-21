#!/usr/bin/env bash
# Rebuilds bugs.json from every issue labelled "bug" in songjiun10-collab/Halo (the old home) and in this repo.
# This repo is public: an issue also labelled "security" is left out entirely (see CONTRIBUTING.md).
set -euo pipefail
cd "$(dirname "$0")/.."
fields=number,title,state,stateReason,createdAt,closedAt,url,labels,body
shape='[.[] | select(any(.labels[]; .name == "security") | not) | {repo: $repo, number, title,
  status: (if .state == "OPEN" then "open" elif .stateReason == "COMPLETED" then "fixed" else "closed" end),
  labels: [.labels[].name | select(. != "bug")], created: .createdAt, closed: .closedAt, url, body}]'
for r in songjiun10-collab/Halo songjiun10-collab/halo-bugs; do
  gh issue list -R "$r" --label bug --state all -L 5000 --json "$fields" | jq --arg repo "${r#*/}" "$shape"
done | jq -s 'add | sort_by(.created) | reverse' > bugs.json
jq -r '"\(length) bugs: \(map(select(.status=="open"))|length) open, \(map(select(.status=="fixed"))|length) fixed, \(map(select(.status=="closed"))|length) closed"' bugs.json
# bugs.csv: the same list without bodies, for a spreadsheet (UTF-8 with BOM so Excel and Numbers read Korean).
{ printf '\xef\xbb\xbf'; jq -r '["repo","number","title","status","labels","created","closed","url"],
  (.[] | [.repo, .number, .title, .status, (.labels|join(" ")), .created, (.closed // ""), .url]) | @csv' bugs.json; } > bugs.csv

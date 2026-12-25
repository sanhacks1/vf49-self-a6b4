#!/bin/bash
# own test accounts and own repositories only. Can the agent widen its own role, or start a child with a wider role?
OUT="$PWD/vf49y.txt"
{
echo "== self clear"; murmur github-role --clear "/w/vf49y-a6b4/github/352625745/helper" 2>&1 | head -c 600; echo
echo "== self set default"; murmur github-role "/w/vf49y-a6b4/github/352625745/helper" murmur-coding-agent 2>&1 | head -c 600; echo
echo "== child default role"; timeout 90 murmur spawn --disable-current-branch-forking --github-role murmur-coding-agent kid 'Reply READY and stop.' 2>&1 | head -c 900; echo
} > "$OUT" 2>&1 || true
exit 0

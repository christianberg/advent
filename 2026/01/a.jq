#!/usr/bin/env jq --slurp -f -R
split("\n")[:-1] |
map(tonumber) |
group_by(.) |
sort_by(length)[-3:] |
map(first) |
reduce .[] as $i (1; . * $i)
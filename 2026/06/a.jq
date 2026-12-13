#!/usr/bin/env jq --slurp -f -R
split("\n")[:-1] |
map(
  split("-") |
  .[0] as $a |
  .[1] |
  split(",") |
  map([{($a): {(.): 1}}, {(.): {($a): 1}}])
) |
flatten |
reduce .[] as $i ({}; . * $i) |
map_values(keys) |
. as $edges |
map_values(select(length == 2)) |
{seen: keys, front: keys} |
until(
  (.front | length) == 1;
  .front = ((.front | map($edges[.]) | flatten | unique) - .seen) |
  .seen += .front
) |
.front[0]

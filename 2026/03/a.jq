#!/usr/bin/env jq --slurp -f -R
split("\n")[:-1] |
map(split("")) as $map |
($map | length) as $h |
($map | first | length) as $w |
[[range($h-1)],[range($w-1)]] |
[combinations] |
map(select(
  $map[.[0]][.[1]] == "#"
)) |
map(
  {x: .[0], y: .[1]} |
  . as $item |
  [range(1; [$h - .x, $w - .y] | max)] |
  map(. as $s | $item | .s = $s)
) |
flatten |
map(select(
  $map[.x+.s][.y]    == "#" and
  $map[.x][.y+.s]    == "#" and
  $map[.x+.s][.y+.s] == "#"
)) |
length

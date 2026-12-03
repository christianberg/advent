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
  [range(1; $h - .x)] |
  map(. as $s | $item | .s = $s)
) |
flatten |
map(
  . as $item |
  [range([.s - $w + .y + 1, 0] | max; [.y, .s - 1] | min + 1)] |
  map(. as $d | $item | .d = $d)
) |
flatten |
map(select(
  $map[.x+.d][.y+.s-.d]   == "#" and
  $map[.x+.s][.y+.s-2*.d] == "#" and
  $map[.x+.s-.d][.y-.d]   == "#"
)) |
length

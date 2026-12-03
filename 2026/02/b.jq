#!/usr/bin/env jq --slurp -f -R
.[:-1] + "r" |
split("") |
map(. as $i | "oygbvr" | index($i)+1) |
group_by(.) |
map({i: first, count: length}) |
sort_by(.i) |
reverse |
reduce .[] as $next (
  {pos: 0, steps: 0};
  .steps += ($next.i - .pos + 6) % 6 + 6 * ($next.count - 1) |
  .pos = $next.i
) |
.steps
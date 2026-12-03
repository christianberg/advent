#!/usr/bin/env jq --slurp -f -R
.[:-1] |
split("") |
reduce .[] as $next (
  {road: "oygbvr", steps: 0};
  .steps += (.road | index($next)) + 1 |
  .road |= .[index($next)+1:] + .[:index($next)+1]
) |
.steps
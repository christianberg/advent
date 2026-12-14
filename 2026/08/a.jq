#!/usr/bin/env jq --slurp -f -Rr
split("\n")[:-1] |
map(
  split(": ") |
  .[1]
) |
(.[1] | tonumber) as $start |
(.[2] | tonumber) as $len |
{seed: .[0] | explode, i: 1, offset: 0} |
until(
  (.seed | length) + .i >= ($start + $len);
  .seed = (.seed + (.seed[:.i] | reverse))[1:] |
  .i += 1
) |
.seed[$start-.i:$start+$len-.i] |
implode

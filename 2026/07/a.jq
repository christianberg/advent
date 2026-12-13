#!/usr/bin/env jq --slurp -f -Rrc
split("\n")[:-1] |
map(
  split(" is ") |
  {key: .[0], value: .[1]} |
  .value |= capture("(between (?<a>[A-Z]+) and (?<b>[A-Z]+))|(at (?<posx>\\d+),(?<posy>\\d+))|(\\+?(?<relx>-?\\d+),\\+?(?<rely>-?\\d+) from (?<anchor>[A-Z]+))")
) |
from_entries as $input |
{known: {}, queries: ["SHOVEL"]} |
until(
  .queries | length == 0;
  .queries[0] as $q |
  if .known[$q] then
    .queries |= .[1:]
  elif $input[$q].posx then
    .known[$q] = ($input[$q] | [.posx, .posy] | map(tonumber))
  elif $input[$q].anchor then
    if .known[$input[$q].anchor] then
      .known[$q] = ([.known[$input[$q].anchor],($input[$q] | [.relx, .rely] | map(tonumber))] | transpose | map(add))
    else
      .queries = ([$input[$q].anchor] + .queries)
    end
  elif $input[$q].a then
    if (.known[$input[$q].a] and .known[$input[$q].b]) then
      .known[$q] = ([.known[$input[$q].a],.known[$input[$q].b]] | transpose | map(add/2))
    else
      if (.known[$input[$q].a] | not) then
        .queries = [$input[$q].a] + .queries
      end |
      if (.known[$input[$q].b] | not) then
        .queries = [$input[$q].b] + .queries
      end
    end
  end
) |
.known.SHOVEL
#!/usr/bin/env jq --slurp -f -R
split("\n")[:-1] |
map(
  split("") as $code |
  {
    ins: [$code[0]],
    s: 1,
    i: 1
  } |
  until(
    .i == ($code | length);
    if .ins[.i%.s]==$code[.i] then
      .i += 1
    elif $code[.i]=="?" then
      .i += 1
    elif .ins[.i%.s]=="?" then
      .ins[.i%.s] = $code[.i]
    else
      .s += 1 |
      .ins = $code[:.s] |
      .i = .s
    end
  ) |
  .s
) |
add
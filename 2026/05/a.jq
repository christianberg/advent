#!/usr/bin/env jq --slurp -f -R

def to_oct:
  tonumber |
  if . == 0 then
    "0"
  else
    [., ""] |
    until(
      .[0]==0;
      [(.[0]/8 | floor), ((.[0]%8 | tostring) + .[1])]
    ) |
    .[1]
  end
;

.[:-1] |
split(" ") |
map(
  .[1:-1] |
  if (. == "bksp") or (. == "oct") then
    {op: .}
  elif (.[:1] == "*") or (.[:1] == "/") then
    {op: .[:1], n: .[1:] | tonumber}
  elif (.[1:3] == "->") then
    {op: "->", n: .[:1], m: .[3:]}
  else
    {op: "app", n: .}
  end
) |
[.,.,.] |
[combinations] |
map(
  reduce .[] as $step (
    "0";
    if $step.op == "app" then
      if . == "0" then
	$step.n
      else
	. + $step.n
      end
    elif $step.op == "*" then
      tonumber * $step.n |
      tostring
    elif $step.op == "/" then
      tonumber / $step.n |
      floor |
      tostring
    elif $step.op == "->" then
      gsub($step.n; $step.m)
    elif $step.op == "oct" then
      to_oct
    elif $step.op == "bksp" then
      .[:-1] |
      if . == "" then "0" else . end
    end
  ) |
  tonumber
) |
unique |
add

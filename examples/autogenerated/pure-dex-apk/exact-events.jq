# Bundle key order is unspecified. A status code ends one observation.
def order:
  ["cold","baseline","warm","recreated"] +
  [range(0;12) | "refuse-\(.)","recover-\(.)"] + ["held","superseded","stale"];
def fields:
  ["case","activity","bitmap","width","height","editor","status","action",
   "component","extra_type","payload","argb","time","callback"] | sort;
reduce (inputs | rtrimstr("\r")) as $line ({events:[], pending:{}};
  if $line | startswith("INSTRUMENTATION_STATUS: ave_") then
    ($line | capture("^INSTRUMENTATION_STATUS: ave_(?<key>[a-z_]+)=(?<value>.*)$")) as $entry
    | if .pending | has($entry.key) then error("duplicate event field")
      else .pending[$entry.key] = $entry.value end
  elif $line | startswith("INSTRUMENTATION_STATUS_CODE:") then
    if $line=="INSTRUMENTATION_STATUS_CODE: 2" and (.pending|keys)==fields
    then .events += [.pending] | .pending={}
    else error("incomplete event or wrong status code") end
  else . end)
| if .pending=={} and (.events|map(.case))==order then .events
  else error("missing, repeated or out-of-order exact observation") end

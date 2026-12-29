local entries = {}
for line in io.stdin:lines() do
  local k, v = line:match("^([^=]+)=(.*)$")
  if k and v then entries[#entries + 1] = { k, v } end
end
table.sort(entries, function(a, b) return a[1] < b[1] end)
for _, pair in ipairs(entries) do
  io.write(pair[1] .. "=" .. pair[2] .. "\n")
end
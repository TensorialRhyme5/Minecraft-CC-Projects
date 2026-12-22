-- Stone puller: moves full stacks of stone from a furnace into a chest.
-- Furnace and chest must BOTH touch the computer, or BOTH be on wired modems.

local ITEM  = "minecraft:stone" -- what to pull
local STACK = 64                -- only pull once this many are ready
local WAIT  = 0.5               -- seconds between checks

local SIDES = { top=true, bottom=true, left=true, right=true, front=true, back=true }

-- Find an inventory by block type, either touching the computer or on modems
local function find(word, touching)
  for _, name in ipairs(peripheral.getNames()) do
    if (SIDES[name] or false) == touching and peripheral.hasType(name, "inventory") then
      for _, t in ipairs({ peripheral.getType(name) }) do
        if t:find(word, 1, true) then return name end
      end
    end
  end
end

local function findBoth()
  for _, touching in ipairs({ false, true }) do
    local f, c = find("furnace", touching), find("chest", touching)
    if f and c then return f, c end
  end
end

local total, last = 0, nil
local function say(msg)
  if msg ~= last then print(msg) last = msg end
end

local function pull()
  local furnace, chest = findBoth()
  if not furnace then
    say("Can't find a furnace and chest. Check they both touch me, or both have modems turned on (red).")
    return
  end
  for slot, item in pairs(peripheral.call(furnace, "list")) do
    if item.name == ITEM and item.count >= STACK then
      local moved = peripheral.call(furnace, "pushItems", chest, slot, STACK)
      total = total + moved
      if moved == 0 then
        say("Stone is ready but won't move. Chest full, or furnace side not set to output?")
      else
        say("Moved " .. total .. " stone so far")
      end
      return
    end
  end
  if total == 0 then say("Running. Waiting for a full stack...") end
end

term.clear()
term.setCursorPos(1, 1)
print("== Stone Puller ==")
while true do
  local ok, err = pcall(pull) -- survives blocks being broken or unloaded
  if not ok then
    if err == "Terminated" then print("Stopped.") return end
    say("Problem: " .. tostring(err))
  end
  sleep(WAIT)
end

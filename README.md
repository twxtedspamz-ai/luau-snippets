# luau-snippets

Small helper modules for Roblox. Copy a file into a `ModuleScript` and `require` it.

The examples assume the modules are in `ReplicatedStorage`.

## NumberFormat

```lua
local NumberFormat = require(game.ReplicatedStorage.NumberFormat)

NumberFormat.commas(1234567) -- "1,234,567"
NumberFormat.clock(125)      -- "2:05"
```

## Shuffle

Returns a shuffled copy and leaves the original list alone. Pass a seeded `Random` to get the same order every time.

```lua
local shuffle = require(game.ReplicatedStorage.Shuffle)

shuffle({ "red", "green", "blue" })
shuffle({ "red", "green", "blue" }, Random.new(42))
```

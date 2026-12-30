--[[
    ============================================================================
     SCRIPT BANANA  •  GITHUB RAW LOADER
    ============================================================================
     Repo     : https://github.com/spidergau/Script-Banana
     Usage    : loadstring(game:HttpGet("<raw-url-cua-loader.lua>"))()
     Direct   : loadstring(game:HttpGet("https://raw.githubusercontent.com/spidergau/Script-Banana/main/ScriptBanana.lua"))()

     Supported downloaders: game:HttpGetAsync, game:HttpGet.
     Supported script runners: loadstring / loadstring(game:HttpGet(...))().
    ============================================================================
]]

local USERNAME = "spidergau"
local REPO = "Script-Banana"
local BRANCHES = { "main", "master" }

local URLS = {}
for _, branch in ipairs(BRANCHES) do
    URLS[#URLS + 1] = string.format("https://raw.githubusercontent.com/%s/%s/%s/ScriptBanana.lua", USERNAME, REPO, branch)
    URLS[#URLS + 1] = string.format("https://cdn.jsdelivr.net/gh/%s/%s@%s/ScriptBanana.lua", USERNAME, REPO, branch)
    URLS[#URLS + 1] = string.format("https://raw.githack.com/%s/%s/%s/ScriptBanana.lua", USERNAME, REPO, branch)
end

local function fetchSource(url)
    local ok, body = pcall(function()
        if type(game.HttpGetAsync) == "function" then
            return game:HttpGetAsync(url)
        end
        return game:HttpGet(url)
    end)
    if ok and type(body) == "string" and #body > 0 then
        return body
    end
    return nil
end

local function runScriptBanana()
    local errors = {}
    for _, url in ipairs(URLS) do
        local source = fetchSource(url)
        if source then
            local chunk, compileErr = loadstring(source, "ScriptBanana")
            if chunk then
                return chunk()
            end
            errors[#errors + 1] = "compile error: " .. tostring(compileErr)
        else
            errors[#errors + 1] = "fetch failed: " .. url
        end
    end
    warn("[Script Banana] Loader failed.\n" .. table.concat(errors, "\n"))
end

runScriptBanana()

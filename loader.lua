--[[
    ============================================================================
     SCRIPT BANANA  •  GITHUB RAW LOADER
    ============================================================================
     1. Push the repo (ScriptBanana.lua, loader.lua, README.md, CHANGELOG.md, docs/)
        to GitHub.
     2. Replace USERNAME and REPO below with your GitHub username and repository.
     3. Paste this file (or its raw URL) into your executor and run.

     Supported downloaders: game:HttpGetAsync, game:HttpGet.
     Supported script runners: loadstring / loadstring(game:HttpGet(...))().
    ============================================================================
]]

local USERNAME = "YOUR_GITHUB_USERNAME"
local REPO = "ScriptBanana"
local BRANCH = "main"

local URLS = {
    string.format("https://raw.githubusercontent.com/%s/%s/%s/ScriptBanana.lua", USERNAME, REPO, BRANCH),
    string.format("https://cdn.jsdelivr.net/gh/%s/%s@%s/ScriptBanana.lua", USERNAME, REPO, BRANCH),
    string.format("https://raw.githack.com/%s/%s/%s/ScriptBanana.lua", USERNAME, REPO, BRANCH),
}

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

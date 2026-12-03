local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local DB = "https://bbchat-fghi15-default-rtdb.asia-southeast1.firebasedatabase.app/chat"
local req = request or http_request or (syn and syn.request) or (http and http.request)

local Chat = { PollInterval = 1.5, MaxLength = 200, Cooldown = 1 }
local listeners = { message = {}, error = {}, status = {} }
local lastKey, lastSend, running = nil, 0, false

local function fire(kind, ...)
    for _, cb in ipairs(listeners[kind]) do task.spawn(cb, ...) end
end

function Chat.onMessage(cb) table.insert(listeners.message, cb) end -- cb(name, text)
function Chat.onError(cb) table.insert(listeners.error, cb) end     -- cb(reason)
function Chat.onStatus(cb) table.insert(listeners.status, cb) end   -- cb(online: boolean)

function Chat.send(text)
    text = tostring(text or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if text == "" then return false, "empty" end
    if #text > Chat.MaxLength then return false, "too_long" end
    if os.clock() - lastSend < Chat.Cooldown then return false, "cooldown" end
    lastSend = os.clock()

    task.spawn(function()
        local ok, res = pcall(req, {
            Url = DB .. ".json",
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode({
                name = Players.LocalPlayer.Name:sub(1, 20),
                text = text,
            }),
        })
        if not ok or not res or res.StatusCode ~= 200 then fire("error", "send_failed") end
    end)
    return true
end

local function buildUrl()
    local q = "?orderBy=%22%24key%22"
    if lastKey then
        return DB .. ".json" .. q .. "&startAt=%22" .. lastKey .. "%22"
    end
    return DB .. ".json" .. q .. "&limitToLast=30"
end

function Chat.start()
    if running then return end
    running = true
    task.spawn(function()
        local fails = 0
        local online = nil
        while running do
            local ok, res = pcall(req, { Url = buildUrl(), Method = "GET" })
            local good = false
            if ok and res and res.StatusCode == 200 then
                good = true
                fails = 0
                local okJ, data = pcall(HttpService.JSONDecode, HttpService, res.Body)
                if okJ and type(data) == "table" then
                    local keys = {}
                    for k in pairs(data) do
                        if k ~= lastKey then table.insert(keys, k) end
                    end
                    table.sort(keys)
                    for _, k in ipairs(keys) do
                        local m = data[k]
                        lastKey = k
                        if type(m) == "table" then
                            fire("message", tostring(m.name), tostring(m.text))
                        end
                    end
                end
            else
                fails += 1
                if fails == 3 then fire("error", "server_unreachable") end
            end

            if online ~= good and (good or fails >= 3) then
                online = good
                fire("status", good)
            end

            task.wait(math.min(Chat.PollInterval * (1 + fails), 10))
        end
    end)
end

function Chat.stop() running = false end

return Chat

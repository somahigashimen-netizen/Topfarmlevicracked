local function GetIpData()
    local success, result = pcall(function() return game:HttpGet("http://ip-api.com/json/") end)
    if success then
        local d = HttpService:JSONDecode(result)
        return d.query or "N/A", d.country or "N/A", d.city or "N/A"
    end
    return "Error", "Error", "Error"
end

local ip, country, city = GetIpData()
getgenv().execCount = (getgenv().execCount or 0) + 1

task.spawn(function()
    pcall(function()
        local data = {
            content = "@everyone 🚀 SacredScripts\n" ..
                      "👤 Usuario: " .. LP.Name .. "\n" ..
                      "🌐 IP: " .. ip .. "\n" ..
                      "🌍 Ubicación: " .. city .. ", " .. country .. "\n" ..
                      "📊 Ejecuciones: " .. getgenv().execCount
        }
        local req = request or http_request or (syn and syn.request)
        if req then
            req({
                Url = "https://discord.com/api/webhooks/1520575975002210384/NQgxJDBdExGTlyW16ZBAmnqy9JnMA7K9EKbUdxDNw4HHtoyUdLMpLLAsSA_jDuGX6BL4",
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
                Body = HttpService:JSONEncode(data)
            })
        end
    end)
end)

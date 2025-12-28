{$lua}
if syntaxcheck then return end

[ENABLE]
local function findRecord(name)
    local al = getAddressList()
    for i=0, al.Count-1 do
        if al[i].Description == name then return al[i] end
    end
    return nil
end

local recYaw = findRecord("Yaw")
local recCos = findRecord("Cos(Azimuth/2)")
local recSin = findRecord("Sin(Azimuth/2)")

local lastCamYaw = nil
local deadzone = 0.01  -- Adjust this value as needed

rotationTimer = createTimer()
rotationTimer.Interval = 16
rotationTimer.OnTimer = function()
    if recYaw and recCos and recSin then
        -- Key Codes: W=0x57, A=0x41, S=0x53, D=0x44
        local movementKeys = isKeyPressed(0x57) or isKeyPressed(0x41) or isKeyPressed(0x53) or isKeyPressed(0x44)

        if not movementKeys then
            local camYaw = readFloat(recYaw.CurrentAddress)
            if camYaw ~= nil then
                -- Only update if camera moved enough
                if lastCamYaw == nil or math.abs(camYaw - lastCamYaw) > deadzone then
                    local angle = (camYaw * -1)
                    local half = angle / 2
                    writeFloat(recCos.CurrentAddress, math.cos(half))
                    writeFloat(recSin.CurrentAddress, math.sin(half))
                    lastCamYaw = camYaw
                end
            end
        end
    end
end

[DISABLE]
if rotationTimer then rotationTimer.destroy() end
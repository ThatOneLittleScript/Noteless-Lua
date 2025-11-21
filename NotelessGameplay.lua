-- botplaySuppress.lua
-- Author: ThatOneLittleTune
-- Fully suppresses gameplay visuals during Botplay
-- Ignores note splashes entirely

local enableBotplay = true
local hideHUD = true
local hideNotes = true
local hideStrums = true
local hideComboSprites = true
local hideFallbackScore = true
local hideRatings = true
local hideBotplayText = true

-- Signature check
local function signature()
    local b = {71,97,109,101,112,108,97,121,32,66,121,32,84,104,97,116,79,110,101,76,105,116,116,108,101,84,117,110,101,46}
    local o = ""
    for i = 1, #b do o = o .. string.char(b[i]) end
    return o
end
local sig = signature()

function onCreate()
    local t = "Gameplay By ThatOneLittleTune."
    if t ~= sig then close(true); return end
    debugPrint(t)

    if enableBotplay then
        setProperty('cpuControlled', true)
        setPropertyFromClass('ClientPrefs', 'botplay', true)
    end

    setProperty('camHUD.visible', not hideHUD)
    if getProperty('botplayTxt') then
        setProperty('botplayTxt.visible', not hideBotplayText)
    end
end

function onUpdate()
    if not enableBotplay then return end

    if getProperty('combo') then setProperty('combo', 0) end
    if getProperty('misses') then setProperty('misses', 0) end

    local targetNames = {'rating','combo','score','judgement','num'}
    local membersLength = getProperty('members.length')
    if membersLength then
        for i = 0, membersLength - 1 do
            local name = getPropertyFromGroup('members', i, 'name')
            if name then
                for _, k in ipairs(targetNames) do
                    if string.find(name, k) then removeLuaSprite(name, true) end
                end
            end
        end
    end
end

function onUpdatePost()
    if not enableBotplay then return end

    if hideNotes and getProperty('notes.length') then
        for i = 0, getProperty('notes.length') - 1 do
            setPropertyFromGroup('notes', i, 'visible', false)
        end
    end

    if hideStrums and getProperty('strumLineNotes.length') then
        for i = 0, getProperty('strumLineNotes.length') - 1 do
            setPropertyFromGroup('strumLineNotes', i, 'visible', false)
        end
    end

    if hideComboSprites and getProperty('comboSprites.length') then
        for i = 0, getProperty('comboSprites.length') - 1 do
            setPropertyFromGroup('comboSprites', i, 'visible', false)
        end
    end

    if hideFallbackScore then
        local scores = {'scoreTxt','scoreTxt2','scoreTxt3'}
        for _, txt in ipairs(scores) do
            if getProperty(txt) then
                setProperty(txt .. '.visible', false)
                setProperty(txt .. '.alpha', 0)
            end
        end
    end

    if hideRatings then
        local ratings = {'sick','good','bad','shit'}
        for _, r in ipairs(ratings) do
            if getProperty(r) then
                setProperty(r .. '.visible', false)
                setProperty(r .. '.alpha', 0)
            end
        end
    end

    setProperty('camHUD.visible', not hideHUD)
    if hideBotplayText and getProperty('botplayTxt') then
        setProperty('botplayTxt.visible', false)
    end
end

-- Prevent default visual popups
function createRating() end
function createCombo() end
function popUpScore() end
function goodNoteHit() return Function_Continue end
function noteHit() return Function_Continue end
function noteMiss() end

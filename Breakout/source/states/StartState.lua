--[[
    The start state should display "Breakout" in a large text, as well as a message
    to press Enter to begin
]]

-- Creates the StartState class that inherits from BaseStates
StartState = class{__includes = BaseState}

-- "Start" or "High Scores" flag
local highlighted = 1

function StartState:update(dt)
    -- Toggles the highlighted option with up or down
    if love.keyboard.wasPressed("up") or love.keyboard.wasPressed("down") then
        highlighted = highlighted == 1 and 2 or 1
        gameSounds["paddle-hit"]:play()
    end

    -- Quit the game with escape
    if love.keyboard.wasPressed("escape") then
        love.event.quit()
    end
end

function StartState:render()
    -- Title
    love.graphics.setFont(gameFonts["large"])
    love.graphics.printf("BREAKOUT", 0, VIRTUAL_HEIGHT / 3, VIRTUAL_WIDTH, "center")

    -- Instructions
    love.graphics.setFont(gameFonts["medium"])

    -- If the first option is hightlighted renders it blue
    if highlighted == 1 then
        love.graphics.setColor(103/255,1,1,1)
    end
    love.graphics.printf("START", 0, VIRTUAL_HEIGHT / 2 + 70, VIRTUAL_WIDTH, "center")

    -- Resets the color
    love.graphics.setColor(1,1,1,1)

    if highlighted == 2 then
        love.graphics.setColor(103/255,1,1,1)
    end
    love.graphics.printf("HIGH SCORES", 0, VIRTUAL_HEIGHT / 2 + 90, VIRTUAL_WIDTH, "center")

    -- reset the color
    love.graphics.setColor(1,1,1,1)
end
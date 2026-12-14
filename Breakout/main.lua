--[[
    Originally developed by Atari in 1976. An effective evolution of
    Pong, Breakout ditched the two-player mechanic in favor of a single-
    player game where the player, still controlling a paddle, was tasked
    with eliminating a screen full of differently placed bricks of varying
    values by deflecting a ball back at them.

    This version is built to more closely resemble the NES than
    the original Pong machines or the Atari 2600 in terms of
    resolution, though in widescreen (16:9) so it looks nicer on
    modern systems.

    https://opengameart.org/users/buch

    Credit for music (great loop):
    http://freesound.org/people/joshuaempyre/sounds/251461/
    http://www.soundcloud.com/empyreanma

]]

-- Instead of putting all the dependencies in the main header, now they are modularized
-- in the souce/Dependencies.lua, it contains constants, libraries and other code.
require "source.Dependencies"

--[[
    Called once when the game starts, it sets the environment so that the game can run.

]]
function love.load()
    -- Sets the default filter to nearest-neighbor
    love.graphics.setDefaultFilter("nearest", "nearest")

    -- RNG seed based on the OS time to be random
    math.randomseed(os.time())

    -- Title bar
    love.window.setTitle("Breakout")

    -- Initilize the font table
    gameFonts = {
        ["small"] = love.graphics.newFont("fonts/font.ttf", 8),
        ["medium"] = love.graphics.newFont("fonts/font.ttf", 16),
        ["large"] = love.graphics.newFont("fonts/font.ttf", 32)
    }

    -- Choses a default font
    love.graphics.setFont(gameFonts["small"])

    -- The graphic's asset table used throughout the states
    gameTextures = {
    ["background"] = love.graphics.newImage("graphics/background.png"),
    ["main"] = love.graphics.newImage("graphics/breakout.png"),
    ["arrows"] = love.graphics.newImage("graphics/arrows.png"),
    ["hearts"] = love.graphics.newImage("graphics/hearts.png"),
    ["particle"] = love.graphics.newImage("graphics/particle.png")
    }

    -- Window initilization 
    love.window.setMode(WINDOW_WIDTH, WINDOW_HEIGHT,{
        vsync = true,
        fullscreen = false,
        resizable = true})
    
    -- Virtual resolution using push
    push.setupScreen(VIRTUAL_WIDTH, VIRTUAL_HEIGHT, {upscale = "normal"})

    -- Sound effects table
    gameSounds = {
        ["paddle-hit"] = love.audio.newSource("sounds/paddle_hit.wav", "static"),
        ["score"] = love.audio.newSource("sounds/score.wav", "static"),
        ["wall-hit"] = love.audio.newSource("sounds/wall_hit.wav", "static"),
        ['confirm'] = love.audio.newSource('sounds/confirm.wav', 'static'),
        ['select'] = love.audio.newSource('sounds/select.wav', 'static'),
        ['no-select'] = love.audio.newSource('sounds/no-select.wav', 'static'),
        ['brick-hit-1'] = love.audio.newSource('sounds/brick-hit-1.wav', 'static'),
        ['brick-hit-2'] = love.audio.newSource('sounds/brick-hit-2.wav', 'static'),
        ['hurt'] = love.audio.newSource('sounds/hurt.wav', 'static'),
        ['victory'] = love.audio.newSource('sounds/victory.wav', 'static'),
        ['recover'] = love.audio.newSource('sounds/recover.wav', 'static'),
        ['high-score'] = love.audio.newSource('sounds/high_score.wav', 'static'),
        ['pause'] = love.audio.newSource('sounds/pause.wav', 'static'),

        ['music'] = love.audio.newSource('sounds/music.wav', 'static')
    }

    
    -- State machine and states
    -- 1. 'start' (the beginning of the game, where we're told to press Enter)
    -- 2. 'paddle-select' (where we get to choose the color of our paddle)
    -- 3. 'serve' (waiting on a key press to serve the ball)
    -- 4. 'play' (the ball is in play, bouncing between paddles)
    -- 5. 'victory' (the current level is over, with a victory jingle)
    -- 6. 'game-over' (the player has lost; display score and allow restart)
    gameStateMachine = StateMachine{
        ["start"] = function() return StartState() end
    }
    gameStateMachine:change("start")


    -- Input table, records all the keys that were pressed
    love.keyboard.keysPressed = {}
end

-- Resizes the screen when the screen is modified
function love.resize(w,h)
    push.resize(w,h)
end

--[[
    The update functions is updated every frame by a small delta time or "dt"
    so it stays consistent independent of hardware
]]
function love.update(dt)
    gameStateMachine:update(dt)

    -- Clear the keys pressed
    love.keyboard.keysPressed = {}
end

-- keypressed() is a callback function to execute the keystokes
function love.keypressed(key)
    -- add to the pressed table this frame
    love.keyboard.keysPressed[key] = true
end

--[[
    A custom function that tests individual keystrokes outside
    of the default `love.keypressed` callback
]]
function love.keyboard.wasPressed(key)
    if love.keyboard.keysPressed[key] then
        return true
    else
        return false
    end
end

function love.draw()
    -- Uses push to draw
    push.start()

    -- Backgrounds are drawn regardless of state
    local backgroundWidth = gameTextures["background"]:getWidth()
    local backgroundHeight = gameTextures["background"]:getHeight()

    love.graphics.draw(gameTextures["background"],
    -- coordinates 0, 0
    0,0,
    -- rotation
    0,
    -- scale factors
    VIRTUAL_WIDTH / (backgroundWidth -1), VIRTUAL_HEIGHT / (backgroundHeight -1))

    -- render the state 
    gameStateMachine:render()

    -- Draws the fps on the screen
    displayFPS()

    push.finish()
end

-- Draws the fps on the left corner of the screen
function displayFPS()
    -- simple FPS display across all states
    love.graphics.setFont(gameFonts['small'])
    love.graphics.setColor(0, 1, 0, 1)
    love.graphics.print('FPS: ' .. tostring(love.timer.getFPS()), 5, 5)
    love.graphics.setColor(1, 1, 1, 1)
end
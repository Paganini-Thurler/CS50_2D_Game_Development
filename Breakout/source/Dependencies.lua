--[[
    Instead of putting all the dependencies on main.lua this file will organize all the
    dependencies and than this file is called on main.lua
]]

-- Constants

-- All the game's  global constants
require "source.constants"

-- Libraries

-- push is a library that allows a game to be drawn at a virtual resolution
push = require "library.push"

-- class is a library that allows OOP representation in lua
Class = require "library.class"


-- States 

-- The state machine class that allows the transition between game states
require "source.StateMachine"

-- All the possible game states
require "source.BaseState"
require "source.StartState"

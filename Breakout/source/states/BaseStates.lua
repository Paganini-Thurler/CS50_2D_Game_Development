-[[
    The BaseState class contains the contract that is required to implement a state.
    Each state must have init, enter, exit, update and render method in order to be
    able to be used in the state machine
]]

BaseState = class{}

function BaseState:init() end
function BaseState:enter() end
function BaseState:extit() end
function BaseState:update(dt) end
function BaseState:render() end
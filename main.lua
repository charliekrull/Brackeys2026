--[[
 A small puzzle game following the theme "Trust no one" for the Brackeys Game Jam 2026.2
 
 Find the safe path across the treacherous terrain.  You can buy maps to help, but beware, most of them are inaccurate. Trust nothing you haven't verified for yourself


]]

require 'src/dependencies'

function love.load()
  io.stdout:setvbuf("no") --[[ turn off buffering for text so we can see everything we print to console immediately]]
  math.randomseed(os.time())
  
  love.window.setMode(WINDOW_WIDTH, WINDOW_HEIGHT)
  
  gFonts = {small = love.graphics.newFont('fonts/Prata-Regular.ttf', 16),
            medium = love.graphics.newFont('fonts/Prata-Regular.ttf', 32),
            large = love.graphics.newFont('fonts/Prata-Regular.ttf', 48),
            xlarge = love.graphics.newFont('fonts/Prata-Regular.ttf', 64)}
  
  gTextures = {terrain = love.graphics.newImage('graphics/terrain_atlas.png')}
  
  gFrames = {}
  for k, texture in pairs(gTextures) do
    gFrames[k] = GenerateQuads(texture, TILE_SIZE, TILE_SIZE)
  end
  
  
  gStateMachine = StateMachine{mainMenu = function() return MainMenuState() end,
                                play = function() return PlayState() end}
  gStateMachine:change('mainMenu', {})
  
  love.keyboard.keysPressed = {}
  love.mouse.clicks = {}
  
end

function love.update(dt)
  
  gStateMachine:update(dt)
  if love.keyboard.wasPressed('escape') then
    love.event.quit()  
  end
  
  love.keyboard.keysPressed = {}
  love.mouse.clicks = {}
end

function love.draw()
  gStateMachine:render()
end

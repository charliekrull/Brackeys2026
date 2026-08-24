--[[the state the player starts the game from]]

MainMenuState = Class{__includes = BaseState}

function MainMenuState:init()
  
end

function MainMenuState:update(dt)
  suit.Label('TITLE', {font = gFonts.xlarge}, 0, WINDOW_HEIGHT/2, WINDOW_WIDTH, 70)
  if suit.Button('Start', {font = gFonts.medium}, 200, WINDOW_HEIGHT/2 + 80, WINDOW_WIDTH-400, 40).hit then
    
    gStateMachine:change('play', {})
    
  end
  
end

function MainMenuState:render()
  love.graphics.clear(COLORS.grey)
  suit.draw()
end

PlayerIdleState = Class{__includes = BaseState}

function PlayerIdleState:init(def)
  for k, v in pairs(def) do
    self[k] = v
  end
  
end

function PlayerIdleState:enter()
  self.entity.dx = 0
  self.entity.dy = 0
end

function PlayerIdleState:update(dt)
  if love.keyboard.isDown('left') or love.keyboard.isDown('right') or love.keyboard.isDown('up') or love.keyboard.isDown('down') then
    self.entity:changeState('move')
  end
  
  
end

function PlayerIdleState:render()
  
end

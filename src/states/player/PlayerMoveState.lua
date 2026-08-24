
PlayerMoveState = Class{__includes = BaseState}

function PlayerMoveState:init(def)
  for k, v in pairs(def) do
    self[k] = v  
  end
  
end

function PlayerMoveState:enter(params)
  
end

function PlayerMoveState:update(dt)
  if love.keyboard.isDown('up') then
    self.entity.dir = 'up'
    self.entity.dy = -self.entity.speed
  end
  
  if love.keyboard.isDown('right') then
    self.entity.dir = 'right'
    self.entity.dx = self.entity.speed
  end
  
  if love.keyboard.isDown('down') then
    self.entity.dir = 'down'
    self.entity.dy = self.entity.speed
  end
  
  if love.keyboard.isDown('left') then
    self.entity.dx = -self.entity.speed
    
  end
  
  
  if not love.keyboard.isDown('up') and not love.keyboard.isDown('right') and not love.keyboard.isDown('left') and not love.keyboard.isDown('down') then
    self.entity:changeState('idle')
  end
  
end

function PlayerMoveState:render()
  
end

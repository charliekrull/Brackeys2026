--Anything that does things. The player, vendors, items

Entity = Class{}

function Entity:init(def)
  for k, v in pairs(def) do
    self[k] = v  
  end
  
  self.dx, self.dy = 0, 0
  
  for k, v in pairs(ENTITY_DEFS[self.entType]) do
    self[k] = v
  end
  
  if self.states then
    if self.entType == 'player' then
      self.stateMachine = StateMachine{idle = function() return PlayerIdleState{entity = self} end,
                                      move = function() return PlayerMoveState{entity = self} end}
                                    
    end
    
    self:changeState(self.state)
    
  end
  
end

function Entity:update(dt)
  if self.stateMachine then self.stateMachine:update(dt) end
  
  if self.dx ~= 0 and self.dy ~= 0 then
    self.dx = self.dx/math.sqrt(2)
    self.dy = self.dy/math.sqrt(2)
    
  end
  
  
  self.x = self.x + self.dx * dt
  self.y = self.y + self.dy * dt
  
  
  
  
end

function Entity:render()
  if self.stateMachine and false then
    self.stateMachine:render()
  else
    love.graphics.draw(gTextures[self.texture], gFrames[self.texture][self.frame], math.floor(self.x), math.floor(self.y))
  end
  
  
end

function Entity:collides(target) --Axis-Aligned Bounding Boxes, ie we assume everything is a rectangle that doesn't rotate
    return not (self.x + self.width < target.x or self.x > target.x + target.width or
                self.y + self.height < target.y or self.y > target.y + target.height)
end

function Entity:changeState(state)
  self.stateMachine:change(state)  
  self.state = state
end

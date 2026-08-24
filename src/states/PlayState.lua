--[[The state where the game is running, the main state where things happen
]]
PlayState = Class{__includes = BaseState}

function PlayState:init(def)
  self:generateLevelMap()
  self.playLayer = self.map:getLayer('Tile Layer 2')
  self.camX, self.camY = 0, 0
  self.player = Entity{x = 5, y = 5, entType = 'player', state = 'idle'}
  self.entities = {self.player, Entity{x = 5 * TILE_SIZE, y = 5 * TILE_SIZE, entType = 'box'}}
end

function PlayState:enter(params)
  for k, v in pairs(params) do
    self[k] = v
    
  end
  
end

function PlayState:update(dt)
  self.map:update(dt)
  if love.mouse.clicks[1] then
    self.playLayer:setTileAtPixelPosition(love.mouse.clicks[1].x + self.camX, love.mouse.clicks[1].y + self.camY, 744)
  end
  
  for _, ent in pairs(self.entities) do
    ent:update(dt)
    if ent.collidable then
      for _, ent2 in pairs(self.entities) do
        if ent ~= ent2 and ent2.collidable and ent:collides(ent2) then
          ent.x = ent.x - ent.dx * dt
          ent.y = ent.y - ent.dy * dt
        end
        
        
      
      
      end
      
    end
    
  end
  
  
--  if love.keyboard.isDown('up') then self.camY = self.camY - CAM_SPEED * dt end
--  if love.keyboard.isDown('right') then self.camX= self.camX + CAM_SPEED * dt end
--  if love.keyboard.isDown('down') then self.camY = self.camY + CAM_SPEED * dt end
--  if love.keyboard.isDown('left') then self.camX = self.camX - CAM_SPEED * dt end
  
end

function PlayState:render()
  --love.graphics.clear(COLORS.orange)
  self:updateCam(self.player)
  love.graphics.translate(math.floor(-self.camX), math.floor(-self.camY))
  self.map:draw()
  for _, ent in pairs(self.entities) do
    
    ent:render()
    
  end
  
end

function PlayState:generateLevelMap() 
  local map = cart.load('graphics/empty.lua')
  local mapLayer = map:getLayer('Tile Layer 2')
  local left, top, right, bottom = mapLayer:getGridBounds()
  
  for y = 0, bottom do
    for x = 0, right do
      mapLayer:setTileAtGridPosition(x, y, 311)
    end
  end
    
      
  
  self.map = map
end

function PlayState:updateCam(target)
 self.camX, self.camY =  target.x + target.width/2 - WINDOW_WIDTH/2, target.y + target.height/2 - WINDOW_HEIGHT/2
end

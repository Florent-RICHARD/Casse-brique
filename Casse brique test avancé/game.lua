local Game = {}

 Game.MAP_WIDTH = 9
 Game.MAP_HEIGHT = 6
 Game.TILE_WIDTH = 50
 Game.TILE_HEIGHT = 25 
 Game.OFFSET_X = 16
 Game.OFFSET_Y = 18

Game.Map = {}
Game.Map =  {
              {1,1,1,1,1,1,1,1,1},
              {2,2,2,2,2,2,2,2,2},
              {3,3,3,3,3,3,3,3,3},
              {4,4,4,4,4,4,4,4,4},
              {5,1,2,5,3,1,5,2,3},
              {0,0,0,0,2,0,0,0,0},
              
            }
            
  Game.TileTextures = {}

function Game.Load()
  Game.TileTextures[0] = nil
  Game.TileTextures[1] = love.graphics.newImage("image/Bricks/Blue_brick.png")
  Game.TileTextures[2] = love.graphics.newImage("image/Bricks/Orange_brick.png")
  Game.TileTextures[3] = love.graphics.newImage("image/Bricks/Green_brick.png")
  Game.TileTextures[4] = love.graphics.newImage("image/Bricks/Red_brick.png")
  Game.TileTextures[5] = love.graphics.newImage("image/Bricks/Metal_brick.png")

end

function Game.Draw()
  local c,l
  
  for l=1, Game.MAP_HEIGHT do
    for c= 1, Game.MAP_WIDTH do
      local id = Game.Map [l][c]
      local texture = Game.TileTextures[id]
      if texture ~= nil then
         love.graphics.draw(texture, (c-1)*Game.TILE_WIDTH + Game.OFFSET_X, (l-1)*Game.TILE_HEIGHT + Game.OFFSET_Y )
      end
    end
  end
end
return Game
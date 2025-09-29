-- Cette ligne permet d'afficher des traces dans la console pendant l'éxécution
io.stdout:setvbuf('no')

-- Empèche Love de filtrer les contours des images quand elles sont redimentionnées
-- Indispensable pour du pixel art
love.graphics.setDefaultFilter("nearest")

-- Cette ligne permet de déboguer pas à pas dans ZeroBraneStudio
if arg[#arg] == "-debug" then require("mobdebug").start() end

local myGame = require("game")

largeur = WINDOWS_WIDTH
hauteur = WINDOWS_HEIGHT

local currentPage = PAGE_BEGINNING
local font
local font2
local musicBalle_Pad = love.audio.newSource("sons/sfx_movement_jump13.wav","static")
local musicBalle_Mur = love.audio.newSource("sons/sfx_movement_jump13_landing.wav","static")
local musicVies = love.audio.newSource("sons/sfx_sounds_interaction23.wav","static")

local nbBriques = {}
nbBriques.niv1 = myGame.MAP_WIDTH * myGame.MAP_HEIGHT - 5

local pad = {}
pad.largeur = 80
pad.hauteur = 20
pad.x = 0
pad.y = 0


local balle = {}
balle.rayon = 7
balle.x = 0
balle.y = 0
balle.vx = 0
balle.vy = 0
balle.colle = true

local mur = {}
mur.img = love.graphics.newImage("image/Conturing.png")
mur.x = 0
mur.y = 0
mur.width = mur.img:getWidth()
mur.height = mur.img:getHeight()
mur.sx = largeur / mur.width   -- Permet de calculer le scale X de l'image
mur.sy = hauteur / mur.height   -- Permet de calculer le scale Y de l'image

local vies = {}
vies.count = NB_VIES
vies.img = love.graphics.newImage("image/life.png")
vies.width, vies.height = vies.img:getDimensions()

function resetNiveau()
  
  pad.y = hauteur - pad.hauteur - 30

  balle.colle = true

  myGame.Load()

  currentPage = PAGE_BEGINNING

  nbBriques.niv1 = myGame.MAP_WIDTH * myGame.MAP_HEIGHT - 5
  
  vies.count = NB_VIES
end

function resetGame(dt)
    pad.x = love.mouse.getX()   -- Le pad bouge par rapport à la souris
  
  if pad.x - pad.largeur/2 <= myGame.OFFSET_X then   -- Permet de bloquer le pad à gauche
     pad.x = myGame.OFFSET_X + pad.largeur/2
  end
  
  if pad.x + pad.largeur/2 >= largeur - myGame.OFFSET_Y then   -- -- Permet de bloquer le pad à droite
     pad.x = largeur - myGame.OFFSET_X - pad.largeur/2
  end
  
  if balle.colle == true then
     balle.x = pad.x
     balle.y = pad.y + (pad.largeur / 2) - balle.rayon
  else
     balle.x = balle.x + (balle.vx * dt)
     balle.y = balle.y + (balle.vy * dt)
  end
  
  if balle.x <= 25 then
     balle.x = 25
     balle.vx = -balle.vx
     musicBalle_Mur:play()
  end
  
  if balle.x >= largeur - 25 then
     balle.x = largeur - 25
     balle.vx = -balle.vx
     musicBalle_Mur:play()
  end
  
  if balle.y <= 20 then
     balle.y = 20
     balle.vy = -balle.vy     
     musicBalle_Mur:play()
  end
  
  if balle.y >= hauteur then
     vies.count = vies.count - 1
     balle.colle = true
     musicVies:play()
  end
  
  local posCollisionPad = pad.y - (pad.hauteur/2) - balle.rayon
  if balle.y > posCollisionPad then
    local dist = math.abs(pad.x - balle.x)
    if dist < (pad.largeur/2) then
       balle.vy = 0 - balle.vy
       balle.y = posCollisionPad
    end
  end
  
  if balle.y == pad.y - (pad.hauteur/2) - balle.rayon and balle.colle == false then
     musicBalle_Pad:play()
  end
  
  local c = math.floor((balle.x - myGame.OFFSET_X - balle.rayon) / myGame.TILE_WIDTH) + 1   -- Math.floor permet d'avoir une valeur sans la virgule
  local l = math.floor((balle.y - myGame.OFFSET_Y - balle.rayon) / myGame.TILE_HEIGHT) + 1
  
  if l >= 1 and l <= myGame.MAP_HEIGHT and c >= 1 and c <= myGame.MAP_WIDTH then
    if myGame.Map[l][c] >= 1 and myGame.Map [l][c] <=4 then -- myGame.Map[l][c] == 2 or myGame.Map[l][c] == 3 or myGame.Map[l][c] == 4 then
       balle.vy = 0 - balle.vy    -- Cette ligne inverse le sens de la balle
       myGame.Map[l][c] = 0           -- Cette ligne permet de faire disparaitre la brique
       nbBriques.niv1 = nbBriques.niv1 - 1
    elseif
       myGame.Map[l][c] == 5 then
       balle.vy = 0 - balle.vy    -- Cette ligne inverse le sens de la balle
       myGame.Map[l][c] = 5           -- Cette ligne permet de faire disparaitre la brique
    end
  end
  
  if vies.count == 0 or nbBriques.niv1 == 0 then
     currentPage = PAGE_END
  end
end

function love.load()
  
font = love.graphics.newFont(32)   -- Initialise font avec une police de taille 32
font2 = love.graphics.newFont(15)
love.graphics.setFont(font)   -- Définit font comme la police utilisée

resetNiveau()

end

function love.update(dt)
  
  if currentPage == PAGE_BEGINNING then
  
  elseif currentPage == PAGE_ROUND then
  
    resetGame(dt)
    
  elseif currentPage == PAGE_END then

  end

end

function love.draw()
  
  if currentPage == PAGE_BEGINNING then
       love.graphics.printf("Casse-briques",0, 0.25 * WINDOWS_HEIGHT, WINDOWS_WIDTH, "center")   -- Écriture
       love.graphics.printf("Appuyez sur 'R' pour commencer", 0, 0.45*WINDOWS_HEIGHT, WINDOWS_WIDTH, "center") -- Écriture
  elseif currentPage == PAGE_ROUND then
  
    love.graphics.rectangle("fill", pad.x - (pad.largeur/2), pad.y - (pad.hauteur/2),pad.largeur, pad.hauteur)
    
    love.graphics.circle("fill", balle.x, balle.y, balle.rayon)
    
    myGame.Draw()
    
    love.graphics.draw(mur.img, mur.x, mur.y, 0, mur.sx, mur.sy)
    
   love.graphics.print("Nombre de brique à casser :" ..tostring(nbBriques.niv1), 150, WINDOWS_HEIGHT - 30, 0, 0.60, 0.60)
    
    for i = 0, vies.count - 1 do
      local viesX = 20 + (i * vies.width)
      love.graphics.draw(vies.img, viesX, WINDOWS_HEIGHT - vies.height)
    end
    
  elseif currentPage == PAGE_END then
       local message = "Victoire !"
    if vies.count == 0 then
       message = "Défaite !"
    end
      love.graphics.printf(message,0, 0.25 * WINDOWS_HEIGHT, WINDOWS_WIDTH, "center")   -- Écriture
      love.graphics.printf("Appuyez sur 'A' pour recommencer", 0, 0.45*WINDOWS_HEIGHT, WINDOWS_WIDTH, "center") -- Écriture
  end
end


function love.keypressed(key)
  
  print(key)
  
  if key == "r" and currentPage == PAGE_BEGINNING then
    
     love.load()
     
     love.update(dt)
    
    myGame.Map =  {
              {1,1,1,1,1,1,1,1,1},
              {2,2,2,2,2,2,2,2,2},
              {3,3,3,3,3,3,3,3,3},
              {4,4,4,4,4,4,4,4,4},
              {5,1,2,5,3,1,5,2,3},
              {0,0,0,0,2,0,0,0,0},
              
            }
     
     currentPage = PAGE_ROUND
  end
  
  if key == "a" and currentPage == PAGE_END then
     currentPage = PAGE_BEGINNING
  end
  
  if key == "space" and balle.colle == true and currentPage == PAGE_ROUND then
     balle.colle = false
     balle.vx = math.random (DEFAULT_VX, -DEFAULT_VX)
     balle.vy = -DEFAULT_VY
  end
  
  if key == "return" and balle.colle == false then
     balle.colle = true
  end
  
  if key == "escape" then
     love.event.quit()   -- Quitte le jeu
  end
  
end
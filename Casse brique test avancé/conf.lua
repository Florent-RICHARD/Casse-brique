function love.conf(t)

  require ('constants')   -- Pour lier le fichier "constants" au fichier "conf"

  t.window.title = TITLE   -- Change le tire de la fenêtre
  t.window.icon = ICON   -- Change l'icon de la fenêtre
  t.window.width = WINDOWS_WIDTH   -- Change la largeur de la fenêtre
  t.window.height = WINDOWS_HEIGHT   -- Change la hauteur de la fenêtre
  
end
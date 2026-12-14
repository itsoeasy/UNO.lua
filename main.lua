window_width = 720
window_height = 1280
window = love.window.setMode(window_height, window_width,{fullscreen = true} )
window_title = love.window.setTitle("My little uno")


signs = {"1", "2", "3", "4", "5", "6", "7", "8", "9"}
colors = {"red", "blue", "yellow", "green"}
deck = {}
player1_cards = {}
player2_cards = {}

index = 0
while index <= 56 {
   
}

--make the deck
for index, color in ipairs(colors) do
   for jendex,sign in ipairs(signs) do 
      temp = {color,sign}
      table.insert(deck, temp)
      table.insert(deck, temp)
    end
end



--distribute the cards to the two player 
for index, card in ipairs(deck) do
   if index % 2 == 0 then
      table.insert(player1_cards, card)
   else
      table.insert(player2_cards, card)
   end

   if index == 14 then
      break
   end
end



function love.load()    
   flag = love.graphics.newImage("flag.png")
end


function love.keypressed(key, scancode, isrepeat)
   if key == "escape" then
      love.event.quit()
   end
end 

function love.draw()   
   love.graphics.clear(167/255, 232/255, 225/255, 255/255)

   love.graphics.draw(flag, window_width/10, window_height/20 )
end

local Bird = require("src.entities.bird")

local Game = {}

function Game.load()
    Bird.load()
end

function Game.update(dt)
    Bird.update(dt)
end

function Game.draw()
    Bird.draw()
end

function Game.keypressed(key)
    if key == "space" then
        Bird.flap()
    end
end

return Game
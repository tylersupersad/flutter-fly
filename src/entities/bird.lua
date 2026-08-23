local Constants = require("src.core.constants")

local Bird = {}

function Bird.load()
    Bird.x = Constants.BIRD_START_X
    Bird.y = Constants.BIRD_START_Y

    Bird.width = 40
    Bird.height = 30

    Bird.velocityY = 0
end

function Bird.update(dt)
    Bird.velocityY = Bird.velocityY + Constants.GRAVITY * dt
    Bird.y = Bird.y + Bird.velocityY * dt
end

function Bird.flap()
    Bird.velocityY = Constants.FLAP_FORCE
end

function Bird.draw()
    love.graphics.rectangle(
        "fill",
        Bird.x,
        Bird.y,
        Bird.width,
        Bird.height
    )
end

return Bird
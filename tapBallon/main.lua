-- Ocultar la barra de estado
display.setStatusBar(display.HiddenStatusBar)

-- Variables globales
local puntuacion = 0
local velocidad = 2 -- Velocidad inicial del circulo
local direccionX = 1
local direccionY = 1
local puntoAudio = audio.loadSound("punto.wav")
local espanto =audio.loadSound("espanto.ogg")

 --Agregar fondos
local fondo = display.newImageRect("Fondo.png", display.contentWidth, display.contentHeight)
fondo.x = display.contentCenterX
fondo.y = display.contentCenterY

local fondo10puntos = display.newImageRect("Fondo2.png", display.contentWidth, display.contentHeight)
fondo10puntos.x = display.contentCenterX
fondo10puntos.y = display.contentCenterY
fondo10puntos.isVisible = false

local fondo20puntos = display.newImageRect("Fondo3.png", display.contentWidth, display.contentHeight)
fondo20puntos.x = display.contentCenterX
fondo20puntos.y = display.contentCenterY
fondo20puntos.isVisible = false

-- Agregar marcador de puntuacion y tiempo
local marcador = display.newText("Puntos: 0", display.contentCenterX, 40, native.systemFont, 30)
marcador:setFillColor(1, 1, 1) -- Color blanco

textoTiempo = display.newText("00:00.00", display.contentCenterX, 65, native.systemFont, 30)
textoTiempo:setFillColor(1, 1, 1)


-- Crear el circulo en movimiento
local circulo = display.newImageRect("Circulo.png", 80, 80)
circulo.x = math.random(80, display.contentWidth - 80)
circulo.y = math.random(80, display.contentHeight - 80)

-- Función para mover el circulo
local function moverCirculo(event)
    circulo.x = circulo.x + (velocidad * direccionX)
    circulo.y = circulo.y + (velocidad * direccionY)

    -- Rebotar en los bordes de la pantalla
    if circulo.x >= display.contentWidth - 40 or circulo.x <= 40 then
        direccionX = -direccionX
    end
    if circulo.y >= display.contentHeight - 40 or circulo.y <= 40 then
        direccionY = -direccionY
    end
end

local function iniciarCronometro()
    InicioTiempo = system.getTimer() -- Record the current time
    -- Update the chronometer every frame, or with a small delay for smoother milliseconds
    timerHandle = timer.performWithDelay(16, updateChronometer, 0) -- 0 iterations means infinite 
end


local function actualizarTiempo()
    local tiemposistema = system.getTimer() - InicioTiempo
    -- conversiones en segundo, minutos etc
    local segundosTotales = math.floor(tiemposistema / 1000)
    local minutos = math.floor(segundosTotales / 60)
    local segundos = segundosTotales % 60
    local milisegundos = math.floor((tiemposistema % 1000) / 10) -- Get two decimal places

    -- Formato de tiempo(e.g., "05:24.89")
    local timeString = string.format("%02d:%02d.%02d", minutos, segundos, milisegundos)
    textoTiempo.text = timeString
end

        -- Función al tocar el circulo
local function tocarCirculo(event)
    if event.phase == "began" then
        puntuacion = puntuacion + 1
        marcador.text = "Puntos: " .. puntuacion
        circulo.x = math.random(80, display.contentWidth - 80)
        circulo.y = math.random(80, display.contentHeight - 80)
        audio.play(puntoAudio)
        if puntuacion >= 20 then
            fondo.isVisible = false
            fondo20puntos.isVisible = true
        elseif puntuacion >=10 then
            fondo20puntos.isVisible = false
            fondo10puntos.isVisible = true
        end
        -- Aumentar velocidad cada 10 puntos
        if puntuacion % 10 == 0 then
            velocidad = velocidad + 1
            audio.play(espanto)
        end
    end
end

-- Agregar eventos

iniciarCronometro()
Runtime:addEventListener("enterFrame", moverCirculo) -- Movimiento continuo
circulo:addEventListener("touch", tocarCirculo) -- Evento de toque

Runtime:addEventListener("enterFrame",actualizarTiempo)
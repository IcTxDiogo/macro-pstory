#Requires AutoHotkey v2.0

CoordMode('Mouse', 'Window')

global poke := 1
global increment := 1
global mapIsOpen := false

stop() {
    send('{Esc}')   ;character stop
    send('{c}')		;poke stop
}

ball() {
    send('{o}')
    click()
}

potionExpedition() {
    send('{j}')
}

potion() {
    send('{p}')
}

toggleMap() {
    global
    actualX := 0
    actualY := 0
    mouseGetPos(&actualX, &actualY)
    if (mapIsOpen) {
        MouseClick('left', 1585, 225, 1, 0)

        mapIsOpen := false
    } else {
        MouseClick('left', 1905, 45, 1, 0)

        mapIsOpen := true
    }
    MouseMove(actualX, actualY, 0)
}

teleport() {
    local lureClickX := 960, lureClickY := 520

    MouseClick('Middle', lureClickX, lureClickY, 1, 0)
    sleep(300)
}

proximoPoke(sleepTime := 700) {
    global
    sleep(sleepTime)
    if (poke < 6) {
        poke := poke + increment    ;proximo poke
    } else {
        poke := 1					;reseta rotação
    }
    send('{' poke '}')				;usa a variavel para saber o proximo poke
    sleep(600)
    send('{c}')						;poke stop
    sleep(50)
}

move(keyNum, sleepTime := 350) {
    send('{f' keyNum '}')
    sleep(sleepTime)
}

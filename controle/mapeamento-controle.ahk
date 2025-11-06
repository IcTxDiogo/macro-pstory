#Requires AutoHotkey v2.0

global DeadzoneMove := 20000
global click_delay_ms := 100
global step_time_ms := 250

^Esc:: InterruptAndReload()

SetTimer(GameLoop, 30)
return

GameLoop() {
    global isLureActive
    static wasd_active := Map("w", false, "a", false, "s", false, "d", false)
    static buttons_pressed := Map()
    static step_timer := A_TickCount

    State := XInput_GetState(0)
    if !State {
        ToolTip("Controle Desconectado", 210, 0)
        return
    }

    ToolTip("Lure Ativado: " . (isLureActive ? "SIM" : "NÃO"), 210, 0)

    isPstoryActive := WinActive("PStory - Samantha")
    if (isPstoryActive) {
        local isMoving := false
        if (State.sThumbLY > DeadzoneMove) {
            isMoving := true, (wasd_active["w"] ? "" : (Send("{w down}"), wasd_active["w"] := true))
        } else {
            if wasd_active["w"] {
                Send("{w up}"), wasd_active["w"] := false
            }
        }
        if (State.sThumbLY < -DeadzoneMove) {
            isMoving := true, (wasd_active["s"] ? "" : (Send("{s down}"), wasd_active["s"] := true))
        } else {
            if wasd_active["s"] {
                Send("{s up}"), wasd_active["s"] := false
            }
        }
        if (State.sThumbLX < -DeadzoneMove) {
            isMoving := true, (wasd_active["a"] ? "" : (Send("{a down}"), wasd_active["a"] := true))
        } else {
            if wasd_active["a"] {
                Send("{a up}"), wasd_active["a"] := false
            }
        }
        if (State.sThumbLX > DeadzoneMove) {
            isMoving := true, (wasd_active["d"] ? "" : (Send("{d down}"), wasd_active["d"] := true))
        } else {
            if wasd_active["d"] {
                Send("{d up}"), wasd_active["d"] := false
            }
        }

        if (isMoving && isLureActive && A_TickCount - step_timer > step_time_ms) {
            local lureClickX := 960, lureClickY := 520
            if (State.sThumbLX > DeadzoneMove) {
                lureClickX := 960 + 60
            } else if (State.sThumbLX < -DeadzoneMove) {
                lureClickX := 960 - 60
            }
            if (State.sThumbLY > DeadzoneMove) {
                lureClickY := 520 - 60
            } else if (State.sThumbLY < -DeadzoneMove) {
                lureClickY := 520 + 60
            }

            Sleep(click_delay_ms)
            MouseClick('Middle', lureClickX, lureClickY, 1, 0)
            step_timer := A_TickCount
        }
    }

    ; --- LÓGICA DOS BOTÕES ---
    if (State.bRightTrigger > 200 && isPstoryActive) {
        if !buttons_pressed.Has("RT") {
            macro(), buttons_pressed["RT"] := true
        }
    } else {
        if buttons_pressed.Has("RT") {
            buttons_pressed.Delete("RT")
        }
    }
    if (State.bLeftTrigger > 200 && isPstoryActive) {
        if !buttons_pressed.Has("LT") {
            ball_controle(), buttons_pressed["LT"] := true
        }
    } else {
        if buttons_pressed.Has("LT") {
            buttons_pressed.Delete("LT")
        }
    }
    if (State.wButtons & XINPUT_GAMEPAD_B && isPstoryActive) {
        if !buttons_pressed.Has("B") {
            useBuff(), buttons_pressed["B"] := true
        }
    } else {
        if buttons_pressed.Has("B") {
            buttons_pressed.Delete("B")
        }
    }
    if (State.wButtons & XINPUT_GAMEPAD_X && isPstoryActive) {
        if !buttons_pressed.Has("X") {
            stop(), buttons_pressed["X"] := true
        }
    } else {
        if buttons_pressed.Has("X") {
            buttons_pressed.Delete("X")
        }
    }
    if (State.wButtons & XINPUT_GAMEPAD_START && isPstoryActive) {
        if !buttons_pressed.Has("Start") {
            InterruptAndReload(), buttons_pressed["Start"] := true
        }
    } else {
        if buttons_pressed.Has("Start") {
            buttons_pressed.Delete("Start")
        }
    }
    if (State.wButtons & XINPUT_GAMEPAD_BACK && isPstoryActive) {
        if !buttons_pressed.Has("Back") {
            toggleMap(), buttons_pressed["Back"] := true
        }
    } else {
        if buttons_pressed.Has("Back") {
            buttons_pressed.Delete("Back")
        }
    }

    ; --- NOVAS LÓGICAS PARA 'A' e 'Y' ---
    if (State.wButtons & XINPUT_GAMEPAD_A && isPstoryActive) {
        if !buttons_pressed.Has("A") {
            potionExpedition()
            isLureActive := true ; Liga o lure automaticamente
            buttons_pressed["A"] := true
        }
    } else {
        if buttons_pressed.Has("A") {
            buttons_pressed.Delete("A")
        }
    }
    if (State.wButtons & XINPUT_GAMEPAD_Y && isPstoryActive) {
        if !buttons_pressed.Has("Y") {
            isLureActive := !isLureActive ; Inverte o estado do lure
            buttons_pressed["Y"] := true
        }
    } else {
        if buttons_pressed.Has("Y") {
            buttons_pressed.Delete("Y")
        }
    }
}

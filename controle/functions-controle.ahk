#Requires AutoHotkey v2.0

; Nova função para a pokébola, com nome exclusivo para o controle
ball_controle() {
    Send('{o}')
    Sleep(100)
    MouseClick('left', 960, 400, 1, 0)
}

; Nova função de buff
useBuff() {
    Send('{f8}')
}

; Nova função de recarregamento com interrupção
InterruptAndReload() {
    if WinActive("PStory - Samantha") {
        Thread "Interrupt"
        Sleep 200
        Reload()
    }
}

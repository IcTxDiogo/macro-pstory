#Requires AutoHotkey v2.0
#SingleInstance Force

#Include lib\XInput.ahk
#Include controle\functions-controle.ahk

#Include components\functions.ahk
#Include components\pokemons.ahk

global poke := 1, mapIsOpen := false, isLureActive := true

;#Include hunts\e-drag.ahk
; #Include hunts\e-terra.ahk
; #Include hunts\combo.ahk
#Include hunts\e-nitar.ahk

#HotIf WinActive('PStory - Samantha')

Numpad1:: reload()
Alt:: toggleMap()
XButton2:: stop()
WheelUp:: ball()
WheelDown:: potionExpedition()
XButton1:: macro()

#HotIf

try {
    XInput_Init()
} catch as e {
    MsgBox("ERRO FATAL AO CARREGAR A BIBLIOTECA XINPUT:`n`n" e.Message)
    ExitApp
}

#Include controle\mapeamento-controle.ahk
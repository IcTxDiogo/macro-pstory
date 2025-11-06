#Requires AutoHotkey v2.0

#Include ./components/functions.ahk
#Include ./components/pokemons.ahk

#HotIf WinActive('PStory - Samantha')

Numpad1:: reload()
Alt:: toggleMap()
XButton2:: stop()
XButton1:: macro()
WheelUp:: ball()
WheelDown:: potionExpedition()

;#Include hunts\e-drag.ahk
; #Include hunts\e-terra.ahk
#Include hunts\combo.ahk

#HotIf
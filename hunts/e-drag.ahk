#Requires AutoHotkey v2.0

action_tank := tankFourMoves
action_default_five := fiveMoves
action_default_four := fourMoves

action_voir_teleport() {
    teleport()
    fourMoves()
}

global rotation := [
    action_tank,
    action_voir_teleport,
    action_default_four,
    action_default_five,
    action_default_five,
    action_default_four
]

macro() {
    global

    loop 6 {
        rotation[poke].Call()
        proximoPoke()
    }
}

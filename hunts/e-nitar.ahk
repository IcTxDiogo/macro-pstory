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
    action_default_five
]

global sleep_times := Map(
    1, 300,
    3, 300,
    5, 1100,
    6, 1100
)

macro() {
    global

    loop 6 {
        rotation[poke].Call()

        if (sleep_times.Has(poke)) {
            proximoPoke(sleep_times[poke])
        } else {
            proximoPoke()
        }
    }
}

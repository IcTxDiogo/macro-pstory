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
    2, 200,
    3, 800,
    4, 200,
    5, 1400,
    6, 1400
)

macro() {
    global

    loop 6 {
        rotation[poke].Call()
        local sleepTime := 700

        if (sleep_times.Has(poke)) {
            sleepTime := sleep_times[poke]
        }
        proximoPoke(sleepTime)
        if (poke = 1) {
            move(5)
        }
    }
}

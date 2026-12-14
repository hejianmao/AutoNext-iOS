
// Appended to the real policy extracted from the patched pager.
let videos = [true, false, false, true, true]
func target(_ start: Int, _ step: Int) -> Int? {
    return AutoNextPolicy.target(count: videos.count, index: start, step: step) { videos[$0] }
}
precondition(target(0, 1) == 3)
precondition(target(3, -1) == 0)
precondition(target(3, 1) == 4)
precondition(target(4, 1) == nil)
precondition(target(0, -1) == nil)
precondition(target(3, 0) == nil)
precondition(target(-1, 1) == nil)
precondition(AutoNextPolicy.target(count: 0, index: 0, step: 1) { _ in true } == nil)
precondition(AutoNextPolicy.direction(distance: 128, velocity: 0, height: 850) == 1)
precondition(AutoNextPolicy.direction(distance: -128, velocity: 0, height: 850) == -1)
precondition(AutoNextPolicy.direction(distance: -27, velocity: -1.4, height: 850) == -1)
precondition(AutoNextPolicy.direction(distance: 21, velocity: -1.7, height: 850) == nil)
precondition(AutoNextPolicy.direction(distance: 6, velocity: 1.8, height: 850) == nil)
precondition(AutoNextPolicy.direction(distance: 20, velocity: 0.2, height: 850) == nil)
print("AutoNext policy: 14 checks passed")


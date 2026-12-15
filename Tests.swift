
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
precondition(target(5, -1) == nil)
precondition(target(2, 2) == nil)
precondition(AutoNextPolicy.target(count: 5000, index: 0, step: 1) { $0 == 4999 } == 4999)
precondition(AutoNextPolicy.target(count: 5000, index: 4999, step: -1) { $0 == 0 } == 0)
precondition(AutoNextPolicy.direction(distance: 120, velocity: 0, height: 900) == 1)
precondition(AutoNextPolicy.direction(distance: -64, velocity: 0, height: 400) == -1)
precondition(AutoNextPolicy.direction(distance: 12, velocity: 2, height: 900) == nil)
precondition(AutoNextPolicy.direction(distance: 120, velocity: 2, height: 0) == nil)
precondition(AutoNextPolicy.direction(distance: .infinity, velocity: 0, height: 900) == nil)
precondition(AutoNextPolicy.direction(distance: 120, velocity: .nan, height: 900) == nil)
print("AutoNext policy: 24 checks passed")

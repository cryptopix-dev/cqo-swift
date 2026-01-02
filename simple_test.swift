import Foundation

// Copying logic here for standalone script execution since we don't have a full SPM build env setups easily in one command
struct Axis {
    static let coherence = "Cr0"
    static let entanglement = "Cr1"
    static let decoherence = "Cr2"
}

class ChromaticState {
    var vector: [Double]

    init(alpha: Double = 1.0, beta: Double = 0.0, gamma: Double = 0.0) {
        self.vector = [alpha, beta, gamma]
        self.normalize()
    }

    func normalize() {
        let sumSq = vector.map { $0 * $0 }.reduce(0, +)
        let mag = sqrt(sumSq)
        if mag == 0 { vector = [1.0, 0.0, 0.0] }
        else { vector = vector.map { $0 / mag } }
    }

    func interact(shearIntensity: Double = 0.1) -> Double {
        let phi = shearIntensity
        let c0 = vector[0]
        let c2 = vector[2]
        let nextC0 = c0 * cos(phi) - c2 * sin(phi)
        let nextC2 = c0 * sin(phi) + c2 * cos(phi)
        vector[0] = nextC0
        vector[2] = nextC2
        self.normalize()
        return abs(vector[2])
    }
}

print("--- CQO Swift Validation ---")
let state = ChromaticState(alpha: 1.0)
print("Initial State: \(state.vector)")

let shear = state.interact(shearIntensity: 0.5)
print("Applying Shear(0.5)...")
print("Shear Metric: \(shear)")

if abs(shear - 0.4794) < 0.001 {
    print("PASS: Math matches expected ontology.")
} else {
    print("FAIL: Math deviation detected.")
}

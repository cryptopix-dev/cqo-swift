import Foundation

public struct Axis {
    public static let coherence = "Cr0"
    public static let entanglement = "Cr1"
    public static let decoherence = "Cr2"
}

public class ChromaticState {
    public var vector: [Double]

    public var c0: Double { return vector[0] }
    public var c1: Double { return vector[1] }
    public var c2: Double { return vector[2] }

    public init(alpha: Double = 1.0, beta: Double = 0.0, gamma: Double = 0.0) {
        self.vector = [alpha, beta, gamma]
        self.normalize()
    }

    public func normalize() {
        let sumSq = vector.map { $0 * $0 }.reduce(0, +)
        let mag = sqrt(sumSq)

        if mag == 0 {
            vector = [1.0, 0.0, 0.0]
        } else {
            vector = vector.map { $0 / mag }
        }
    }

    public func evolve(delta: Double) {
        let theta = delta * 0.5
        let c0 = vector[0]
        let c1 = vector[1]

        let nextC0 = c0 * cos(theta) - c1 * sin(theta)
        let nextC1 = c0 * sin(theta) + c1 * cos(theta)

        vector[0] = nextC0
        vector[1] = nextC1
        self.normalize()
    }

    public func interact(shearIntensity: Double = 0.1) -> Double {
        let phi = shearIntensity
        let c0 = vector[0]
        let c2 = vector[2]

        let nextC0 = c0 * cos(phi) - c2 * sin(phi)
        let nextC2 = c0 * sin(phi) + c2 * cos(phi)

        vector[0] = nextC0
        vector[2] = nextC2
        self.normalize()

        return self.calculateShear()
    }

    public func calculateShear() -> Double {
        return abs(vector[2])
    }

    public func measure() -> String {
        let r = Double.random(in: 0...1)
        let p0 = vector[0] * vector[0]
        let p1 = vector[1] * vector[1]

        if r < p0 {
            vector = [1.0, 0.0, 0.0]
            return Axis.coherence
        } else if r < p0 + p1 {
            vector = [0.0, 1.0, 0.0]
            return Axis.entanglement
        } else {
            vector = [0.0, 0.0, 1.0]
            return Axis.decoherence
        }
    }
}

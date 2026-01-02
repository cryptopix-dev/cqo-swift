import Foundation

public class NoiseEngine {
    private var x: Double

    public init(seed: Double = 0.5) {
        self.x = seed
    }

    public func drift() -> Double {
        let r = 3.99
        x = r * x * (1 - x)
        return x * 0.1
    }
}

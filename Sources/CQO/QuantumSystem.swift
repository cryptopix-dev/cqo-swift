import Foundation

public class QuantumSystem {
    public let id: String
    public var chi: ChromaticState
    public weak var entangledPartner: QuantumSystem?

    public init(id: String) {
        self.id = id
        self.chi = ChromaticState(alpha: 1.0)
    }

    public func entangle(with otherSystem: QuantumSystem) {
        self.entangledPartner = otherSystem
        otherSystem.entangledPartner = self

        let bellVal = 0.70710678
        self.chi.vector = [bellVal, bellVal, 0.0]
        otherSystem.chi.vector = [bellVal, bellVal, 0.0]

        self.chi.normalize()
        otherSystem.chi.normalize()
    }

    public func checkCorrelation() -> Double {
        guard let partner = entangledPartner else { return 0.0 }

        let dot = (self.chi.vector[0] * partner.chi.vector[0]) +
                  (self.chi.vector[1] * partner.chi.vector[1]) +
                  (self.chi.vector[2] * partner.chi.vector[2])
        
        return abs(dot)
    }
}

import Foundation

public struct QKDResult {
    public let success: Bool
    public let key: String
    public let isSecure: Bool
}

public class QKDSession {
    public let alice: QuantumSystem
    public let bob: QuantumSystem
    public var keyBuffer: [Int] = []
    public var isSecure: Bool = true

    public init(alice: QuantumSystem, bob: QuantumSystem) {
        self.alice = alice
        self.bob = bob
    }

    public func negotiateKey(bitLength: Int = 128) -> QKDResult {
        keyBuffer = []
        var attempts = 0
        let maxAttempts = bitLength * 10

        while keyBuffer.count < bitLength && attempts < maxAttempts {
            attempts += 1
            
            // 1. Preparation
            let bit = Int.random(in: 0...1)
            let basis = Int.random(in: 0...1) == 0 ? "RECT" : "DIAG"
            
            alice.chi.normalize()
            if basis == "RECT" {
                alice.chi.vector = bit == 0 ? [1,0,0] : [0,1,0]
            } else {
                let bell = 0.70710678
                alice.chi.vector = bit == 0 ? [bell, bell, 0] : [bell, -bell, 0]
            }

            // 2. Noise Check
            if alice.chi.calculateShear() > 0.1 {
                isSecure = false
                continue
            }

            // 3. Measurement
            let bobBasis = Int.random(in: 0...1) == 0 ? "RECT" : "DIAG"
            
            if basis == bobBasis {
                keyBuffer.append(bit)
            }
        }

        let keyString = keyBuffer.map { String($0) }.joined()
        return QKDResult(success: keyBuffer.count == bitLength, key: keyString, isSecure: isSecure)
    }
}

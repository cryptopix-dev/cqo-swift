import Foundation

public class FileSealer {
    public static func seal(fileHash: String) -> ChromaticState {
        // 1. Seed Generation (Parse Hex)
        let segmentA = UInt32(fileHash.prefix(8), radix: 16) ?? 0
        let start = fileHash.index(fileHash.startIndex, offsetBy: 8)
        let end = fileHash.index(start, offsetBy: 8)
        let segmentB = UInt32(fileHash[start..<end], radix: 16) ?? 0

        // 2. Map to Spherical
        let maxInt = Double(UInt32.max)
        let theta = (Double(segmentA) / maxInt) * Double.pi
        let phi = (Double(segmentB) / maxInt) * (2 * Double.pi)

        // 3. Spherical to Cartesian
        var alpha = sin(theta) * cos(phi)
        let beta = sin(theta) * sin(phi)
        let gamma = cos(theta)

        // 4. Enforce Coherence
        alpha = abs(alpha) + 0.5

        return ChromaticState(alpha: alpha, beta: beta, gamma: gamma)
    }

    public static func verify(vectorState: ChromaticState, originalHash: String) -> Bool {
        let expectedState = seal(fileHash: originalHash)
        
        // Dot Product
        let dot = (vectorState.c0 * expectedState.c0) +
                  (vectorState.c1 * expectedState.c1) +
                  (vectorState.c2 * expectedState.c2)
        
        return dot > 0.999
    }
}

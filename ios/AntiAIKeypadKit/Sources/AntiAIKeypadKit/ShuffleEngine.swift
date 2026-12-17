// SPDX-License-Identifier: Apache-2.0

/// Produces uniformly random permutations of the digits 0-9.
///
/// Security rule: production code MUST use `shuffledDigits()`, which draws from
/// `SystemRandomNumberGenerator` (cryptographically secure on Apple platforms).
/// The generic overload exists only so unit tests can use a seeded generator.
public struct ShuffleEngine {

    public static let digitCount = 10

    public init() {}

    /// A new random ordering of the digits 0...9 using the system CSPRNG.
    public func shuffledDigits() -> [Int] {
        var generator = SystemRandomNumberGenerator()
        return shuffledDigits(using: &generator)
    }

    /// Fisher-Yates shuffle with an injectable generator (tests only).
    public func shuffledDigits<G: RandomNumberGenerator>(using generator: inout G) -> [Int] {
        var digits = Array(0..<Self.digitCount)
        for i in stride(from: digits.count - 1, through: 1, by: -1) {
            let j = Int.random(in: 0...i, using: &generator)
            digits.swapAt(i, j)
        }
        return digits
    }
}

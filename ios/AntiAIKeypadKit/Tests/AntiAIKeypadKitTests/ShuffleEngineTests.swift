// SPDX-License-Identifier: Apache-2.0
import XCTest
@testable import AntiAIKeypadKit

/// Deterministic generator for tests only (SplitMix64).
private struct SeededGenerator: RandomNumberGenerator {
    var state: UInt64
    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }
}

final class ShuffleEngineTests: XCTestCase {

    func testEveryLayoutIsAPermutationOfAllTenDigits() {
        let engine = ShuffleEngine()
        for _ in 0..<1_000 {
            let layout = engine.shuffledDigits()
            XCTAssertEqual(layout.count, 10)
            XCTAssertEqual(Set(layout), Set(0...9))
        }
    }

    func testEachDigitLandsInEachPositionUniformly() {
        let engine = ShuffleEngine()
        var generator = SeededGenerator(state: 42)
        let trials = 100_000
        var counts = Array(repeating: Array(repeating: 0, count: 10), count: 10) // [digit][position]
        for _ in 0..<trials {
            for (position, digit) in engine.shuffledDigits(using: &generator).enumerated() {
                counts[digit][position] += 1
            }
        }
        let expected = trials / 10
        // Standard deviation ~95; allow 6 sigma.
        for digit in 0..<10 {
            for position in 0..<10 {
                XCTAssertLessThan(abs(counts[digit][position] - expected), 600,
                                  "digit \(digit) at position \(position)")
            }
        }
    }

    func testLayoutsActuallyChange() {
        let engine = ShuffleEngine()
        let distinct = Set((0..<50).map { _ in engine.shuffledDigits() })
        XCTAssertGreaterThan(distinct.count, 40)
    }
}

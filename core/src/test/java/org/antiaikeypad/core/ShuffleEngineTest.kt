// SPDX-License-Identifier: Apache-2.0
package org.antiaikeypad.core

import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test
import java.util.Random
import kotlin.math.abs

class ShuffleEngineTest {

    @Test
    fun everyLayoutIsAPermutationOfAllTenDigits() {
        val engine = ShuffleEngine()
        repeat(1_000) {
            val layout = engine.shuffledDigits()
            assertEquals(10, layout.size)
            assertEquals((0..9).toSet(), layout.toSet())
        }
    }

    @Test
    fun eachDigitLandsInEachPositionUniformly() {
        val engine = ShuffleEngine(Random(42))
        val trials = 100_000
        val counts = Array(10) { IntArray(10) } // counts[digit][position]
        repeat(trials) {
            engine.shuffledDigits().forEachIndexed { position, digit -> counts[digit][position]++ }
        }
        val expected = trials / 10
        // Standard deviation ~95; allow 6 sigma.
        for (digit in 0..9) for (position in 0..9) {
            val deviation = abs(counts[digit][position] - expected)
            assertTrue("digit $digit at position $position off by $deviation", deviation < 600)
        }
    }

    @Test
    fun layoutsActuallyChange() {
        val engine = ShuffleEngine()
        val distinct = (1..50).map { engine.shuffledDigits() }.toSet()
        assertTrue("expected many distinct layouts, got ${distinct.size}", distinct.size > 40)
    }
}

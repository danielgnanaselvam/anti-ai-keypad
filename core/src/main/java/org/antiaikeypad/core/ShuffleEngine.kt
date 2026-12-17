// SPDX-License-Identifier: Apache-2.0
package org.antiaikeypad.core

import java.security.SecureRandom
import java.util.Random

/**
 * Produces uniformly random permutations of the digits 0-9.
 *
 * Security rule: production code MUST use the default [SecureRandom].
 * A predictable generator lets an attacker (or an AI model) learn the
 * layout sequence and defeats the whole point of scrambling.
 * The [random] parameter exists only so unit tests can use a seeded source.
 */
class ShuffleEngine(private val random: Random = SecureRandom()) {

    /** Returns a new random ordering of the digits 0..9 (Fisher-Yates shuffle). */
    fun shuffledDigits(): List<Int> {
        val digits = IntArray(DIGIT_COUNT) { it }
        for (i in digits.lastIndex downTo 1) {
            val j = random.nextInt(i + 1)
            val tmp = digits[i]
            digits[i] = digits[j]
            digits[j] = tmp
        }
        return digits.toList()
    }

    companion object {
        const val DIGIT_COUNT = 10
    }
}

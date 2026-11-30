package main

import "core:math"

calc :: proc(chain_count, chain_length: int) {
	for chain in 0 ..< chain_count {
		x2 := 0.0
		m := 0.0
		r0 := 0.0

		fake_write(&x2)
		fake_write(&m)
		fake_write(&r0)

		for i := 0; i < chain_length; i += 8 {
			r0 = math.fmuladd(r0, x2, m)
			r0 = math.fmuladd(r0, x2, m)
			r0 = math.fmuladd(r0, x2, m)
			r0 = math.fmuladd(r0, x2, m)
			r0 = math.fmuladd(r0, x2, m)
			r0 = math.fmuladd(r0, x2, m)
			r0 = math.fmuladd(r0, x2, m)
			r0 = math.fmuladd(r0, x2, m)
		}
	}
}

calc_x8 :: proc(chain_count, chain_length: int) {
	for i := 0; i < chain_count; i += 8 {
		x2 := 0.0
		m := 0.0

		r0 := 0.0
		r1 := 0.0
		r2 := 0.0
		r3 := 0.0
		r4 := 0.0
		r5 := 0.0
		r6 := 0.0
		r7 := 0.0

		fake_write(&x2)
		fake_write(&m)

		fake_write(&r0)
		fake_write(&r1)
		fake_write(&r2)
		fake_write(&r3)
		fake_write(&r4)
		fake_write(&r5)
		fake_write(&r6)
		fake_write(&r7)

		for i := 0; i < chain_length; i += 1 {
			r0 = math.fmuladd(r0, x2, m)
			r1 = math.fmuladd(r1, x2, m)
			r2 = math.fmuladd(r2, x2, m)
			r3 = math.fmuladd(r3, x2, m)
			r4 = math.fmuladd(r4, x2, m)
			r5 = math.fmuladd(r5, x2, m)
			r6 = math.fmuladd(r6, x2, m)
			r7 = math.fmuladd(r7, x2, m)
		}
	}
}

fake_write :: asm(x: ^f64) [ #volatile ] {}

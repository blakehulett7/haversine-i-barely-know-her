package main

import "../../bath"
import "core:fmt"

main :: proc() {
	table := #simd[4]f64{.25, .5, .9, 1.1}
	fmt.printfln("%016x", bath.predicated_less_than_one(table))
}

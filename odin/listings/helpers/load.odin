package helpers

import "../../generator"
import "core:fmt"
import "core:os"
import "core:slice"

load_pairs :: proc() -> []generator.Pair {
	data, err := os.read_entire_file("../../data/pairs.f64", context.allocator)
	if err != nil {
		fmt.println("could not read input pairs")
		os.exit(1)
	}
	return slice.reinterpret([]generator.Pair, data)
}

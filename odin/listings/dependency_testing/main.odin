package main

import "../../generator"
import reps "../../reps/tester"
import "../helpers"
import "base:intrinsics"
import "core:fmt"

main :: proc() {
	fmt.println("Jesus is Lord")

	total_count := 1024 * 1024
	testers: [256 / 8]reps.tester
	x8_testers: [256 / 8]reps.tester
	cpu_freq := intrinsics.read_cycle_counter_frequency()

	pairs := helpers.load_pairs()
	size := f64(len(pairs))
	target_size := u64(size * size_of(generator.Pair))

	for chain_length := 8; chain_length <= 256; chain_length += 8 {
		fmt.printfln("\n--- %d ---", chain_length)
		t := &testers[chain_length / 8 - 1]
		reps.start_wave(t, cpu_freq)

		chain_count := total_count / chain_length

		for reps.is_testing(t) {
			reps.begin_time(t)
			calc(chain_count, chain_length)
			reps.end_time(t, u64(total_count))
		}
	}

	for chain_length := 8; chain_length <= 256; chain_length += 8 {
		fmt.printfln("\n--- %d ---", chain_length)
		t := &x8_testers[chain_length / 8 - 1]
		reps.start_wave(t, cpu_freq)

		chain_count := total_count / chain_length

		for reps.is_testing(t) {
			reps.begin_time(t)
			calc_x8(chain_count, chain_length)
			reps.end_time(t, u64(total_count))
		}
	}

	fmt.println("\nlength,gOps/second,x8")
	for t, i in testers {
		t_x8 := x8_testers[i]

		seconds := reps.seconds_from_cpu_time(f64(t.results.min[reps.properties.time]), cpu_freq)
		best_bandwidth := f64(total_count) / (1000 * 1000 * 1000 * seconds)

		seconds_x8 := reps.seconds_from_cpu_time(
			f64(t_x8.results.min[reps.properties.time]),
			cpu_freq,
		)
		best_bandwidth_x8 := f64(total_count) / (1000 * 1000 * 1000 * seconds_x8)

		fmt.printfln("%d,%f,%f", (i + 1) * 8, best_bandwidth, best_bandwidth_x8)
	}
}

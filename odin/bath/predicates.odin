package bath

import "core:simd"

Half_PI_Vector: #simd[2]f64 = Half_PI
Max_ArcSine_Squared_Vector: #simd[2]f64 = Max_ArcSine_Squared

predicated_asine :: proc(vector_a: #simd[2]f64) -> #simd[2]f64 {
	needs_transform := predicated_needs_transform(vector_a)

	one: #simd[2]f64 = 1.0
	transformed := one - vector_a
	retained := vector_a

	asine_input := simd.select(needs_transform, transformed, retained)
	core := wide_minimax_arcsine_unrolled_from_squared(asine_input)

	transformed = Half_PI_Vector - core
	retained = core
	asine_out := simd.select(needs_transform, transformed, retained)

	return asine_out
}

predicated_less_than_one :: proc(vector_a: #simd[2]f64) -> #simd[2]u64 {
	return simd.lanes_lt(vector_a, 1.0)
}

predicated_needs_transform :: proc(vector_a: #simd[2]f64) -> #simd[2]u64 {
	return simd.lanes_gt(vector_a, Max_ArcSine_Squared_Vector)
}

wide_minimax_arcsine_unrolled_from_squared :: proc(x2_vec: #simd[2]f64) -> #simd[2]f64 {
	x := simd.sqrt(x2_vec)

	res: #simd[2]f64 = 0h3fedfc53682725ca
	res = simd.fused_mul_add(res, x2_vec, 0hc00bec6daf74ed61)
	res = simd.fused_mul_add(res, x2_vec, 0h4018bf4dadaf548c)
	res = simd.fused_mul_add(res, x2_vec, 0hc01b06f523e74f33)
	res = simd.fused_mul_add(res, x2_vec, 0h4014537ddde2d76d)
	res = simd.fused_mul_add(res, x2_vec, 0hc006067d334b4792)
	res = simd.fused_mul_add(res, x2_vec, 0h3ff1fb54da575b22)
	res = simd.fused_mul_add(res, x2_vec, 0hbfd57380bcd2890e)
	res = simd.fused_mul_add(res, x2_vec, 0h3fb69b370aad086e)
	res = simd.fused_mul_add(res, x2_vec, 0hbf721438ccc95d62)
	res = simd.fused_mul_add(res, x2_vec, 0h3f8b8a33b8e380ef)
	res = simd.fused_mul_add(res, x2_vec, 0h3f8c37061f4e5f55)
	res = simd.fused_mul_add(res, x2_vec, 0h3f91c875d6c5323d)
	res = simd.fused_mul_add(res, x2_vec, 0h3f96e88ce94d1149)
	res = simd.fused_mul_add(res, x2_vec, 0h3f9f1c73443a02f5)
	res = simd.fused_mul_add(res, x2_vec, 0h3fa6db6db3184756)
	res = simd.fused_mul_add(res, x2_vec, 0h3fb3333333380df2)
	res = simd.fused_mul_add(res, x2_vec, 0h3fc555555555531e)
	res = simd.fused_mul_add(res, x2_vec, 0h3ff0000000000000)

	return res * x
}

as_vec :: proc(x: f64) -> #simd[2]f64 {
	res: #simd[2]f64 = x
	return res
}

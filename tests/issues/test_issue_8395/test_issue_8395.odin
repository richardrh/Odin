package test_issue_8395

B :: bit_field u32 {
	a: u32 | 8,
	b: u32 | 24,
}

main :: proc() {
	_ = offset_of_by_string(B, "a")
	_ = offset_of_by_string(B, "b")
}

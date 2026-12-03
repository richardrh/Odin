// Tests issue #8013 https://github.com/odin-lang/Odin/issues/8013
// `intrinsics.procedure_of` of a procedure group call used as a runtime value
package test_issue_8013

import "base:intrinsics"
import "core:testing"

group_int :: proc(x: int) -> int { return x + 1 }
group_str :: proc(s: string) -> int { return len(s) * 10 }
group :: proc{group_int, group_str}

@(test)
test_issue_8013 :: proc(t: ^testing.T) {
	p := intrinsics.procedure_of(group(1))
	q := intrinsics.procedure_of(group("ab"))
	testing.expect_value(t, p(41), 42)
	testing.expect_value(t, q("abc"), 30)

	m := intrinsics.procedure_of(make([dynamic]int))
	d, _ := m(context.allocator, #location())
	defer delete(d)
	testing.expect_value(t, len(d), 0)
}

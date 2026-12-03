// Tests issue #8454 https://github.com/odin-lang/Odin/issues/8454
// A local constant aliasing an attributed procedure through `when` must not inherit its attributes
package test_issue_8454

import "core:testing"

foo :: proc(x: int) -> int { return x }
@(require_results) bar :: proc(x: int) -> int { return x + 1 }

@(test)
test_when_alias_of_attributed_proc :: proc(t: ^testing.T) {
	T :: int
	a :: (bar when T == f64 else foo)
	b :: (foo when T == f64 else bar)
	testing.expect_value(t, a(1), 1)
	testing.expect_value(t, b(1), 2)
}
